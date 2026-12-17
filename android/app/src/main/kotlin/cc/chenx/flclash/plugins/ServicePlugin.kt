package cc.chenx.flclash.plugins

import androidx.lifecycle.DefaultLifecycleObserver
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.LifecycleOwner
import cc.chenx.flclash.ServiceController
import cc.chenx.flclash.ServiceState
import cc.chenx.flclash.RunState
import cc.chenx.flclash.invokeMethodOnMainThread
import cc.chenx.flclash.common.Components
import cc.chenx.flclash.models.SharedState
import com.google.gson.Gson
import com.google.gson.JsonArray
import com.google.gson.JsonElement
import com.google.gson.JsonParser
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.launch

class ServicePlugin :
    FlutterPlugin,
    MethodChannel.MethodCallHandler,
    ActivityAware,
    DefaultLifecycleObserver {
    private lateinit var channel: MethodChannel
    private lateinit var scope: CoroutineScope
    private val gson = Gson()
    private val listenerLock = Any()
    private var commandCount = 0
    private var activityLifecycle: Lifecycle? = null
    private var isEngineAttached = false
    private var isInitialized = false
    private var isForeground = false
    private var isListenerAttached = false
    private val eventBuffer = BackgroundEventBuffer()

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        synchronized(listenerLock) {
            isEngineAttached = true
        }
        scope = CoroutineScope(SupervisorJob() + Dispatchers.Default)
        channel = MethodChannel(binding.binaryMessenger, "${Components.PACKAGE_NAME}/service")
        channel.setMethodCallHandler(this)
        scope.launch {
            ServiceState.runState.collect { state ->
                val tunnelState = when (state) {
                    RunState.STARTED -> "connected"
                    RunState.STOPPED -> "disconnected"
                    RunState.STARTING, RunState.STOPPING -> "pending"
                }
                channel.invokeMethodOnMainThread("tunnelState", tunnelState)
            }
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        detachActivityLifecycle()
        channel.setMethodCallHandler(null)
        scope.cancel()
        synchronized(listenerLock) {
            isEngineAttached = false
            isInitialized = false
            isForeground = false
            isListenerAttached = false
            eventBuffer.clear()
            ServiceController.setEventListener(null)
        }
    }

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        detachActivityLifecycle()
        val lifecycle = (binding.activity as? LifecycleOwner)?.lifecycle
        if (lifecycle != null) {
            activityLifecycle = lifecycle
            setForeground(lifecycle.currentState.isAtLeast(Lifecycle.State.STARTED))
            lifecycle.addObserver(this)
        } else {
            setForeground(true)
        }
    }

    override fun onDetachedFromActivityForConfigChanges() {
        detachActivityLifecycle()
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
        onAttachedToActivity(binding)
    }

    override fun onDetachedFromActivity() {
        detachActivityLifecycle()
    }

    override fun onStart(owner: LifecycleOwner) {
        setForeground(true)
    }

    override fun onStop(owner: LifecycleOwner) {
        setForeground(false)
    }

    private fun detachActivityLifecycle() {
        activityLifecycle?.removeObserver(this)
        activityLifecycle = null
        setForeground(false)
    }

    private fun setForeground(foreground: Boolean) {
        synchronized(listenerLock) {
            isForeground = foreground
            if (foreground && isEngineAttached && isInitialized) {
                dispatchEventsLocked(eventBuffer.drain())
            }
        }
    }

    private fun syncEventListenerLocked(): Result<Unit> {
        val shouldAttach = isEngineAttached && isInitialized
        if (shouldAttach == isListenerAttached) {
            return Result.success(Unit)
        }
        return if (shouldAttach) {
            ServiceController.setEventListener(::sendEvent)
                .onSuccess { isListenerAttached = true }
        } else {
            isListenerAttached = false
            ServiceController.setEventListener(null)
        }
    }

    override fun onMethodCall(call: MethodCall, rawResult: MethodChannel.Result) {
        // Most handlers below reply from a scope worker on Dispatchers.Default,
        // but a MethodChannel.Result has to be answered on the platform thread.
        // Wrapping once here covers every branch, including notImplemented.
        val result = MainThreadResult(rawResult)
        when (call.method) {
            "init" -> initialize(result)
            "shutdown" -> shutdown(result)
            "invokeMethod" -> invokeMethod(call, result)
            "getRunTime" -> getRunTime(result)
            "getActiveVpnOptions" -> scope.launch {
                result.success(ServiceController.runtime?.requested?.let { gson.toJson(it) })
            }
            "syncState" -> syncState(call, result)
            "start" -> start(call, result)
            "stop" -> stop(result)
            else -> result.notImplemented()
        }
    }

    private fun initialize(result: MethodChannel.Result) {
        val attachResult = synchronized(listenerLock) {
            isInitialized = true
            syncEventListenerLocked().onFailure {
                isInitialized = false
            }
        }
        attachResult
            .onSuccess { result.success("") }
            .onFailure { error -> result.success(error.message.orEmpty()) }
    }

    private fun shutdown(result: MethodChannel.Result) {
        synchronized(listenerLock) {
            isInitialized = false
            isListenerAttached = false
            eventBuffer.clear()
            ServiceController.setEventListener(null)
        }
        result.success(true)
    }

    private fun invokeMethod(call: MethodCall, result: MethodChannel.Result) {
        val data = call.arguments as? String
        if (data == null) {
            result.error("INVALID_ARGUMENT", "Method call payload must be a string", null)
            return
        }
        scope.launch {
            ServiceController.invokeMethod(data) { response ->
                result.success(response)
            }.onFailure { error ->
                result.error("CORE_ERROR", error.message, null)
            }
        }
    }

    private fun getRunTime(result: MethodChannel.Result) {
        scope.launch {
            result.success(ServiceState.awaitRunTime())
        }
    }

    private fun syncState(call: MethodCall, result: MethodChannel.Result) {
        val state = sharedState(call)
        if (state == null) {
            result.success("Invalid shared state")
            return
        }
        ServiceState.syncSharedState(state)
        result.success("")
    }

    private fun start(call: MethodCall, result: MethodChannel.Result) {
        commandCount++
        val state = sharedState(call)
        if (state == null) {
            result.success(false)
            return
        }
        ServiceState.syncSharedState(state)
        ServiceState.requestStart()
        result.success(true)
    }

    private fun sharedState(call: MethodCall): SharedState? {
        val data = call.arguments as? String ?: return null
        return runCatching {
            gson.fromJson(data, SharedState::class.java)
        }.getOrNull()
    }

    private fun stop(result: MethodChannel.Result) {
        commandCount++
        ServiceState.requestStop()
        result.success(true)
    }

    // Read on the platform thread, where start and stop arrive: the count and the intent are one
    // instant, and Dart drops the report unless the count matches the commands it has sent.
    fun notifyStopped() {
        scope.launch(Dispatchers.Main) {
            if (!ServiceState.isRunRequested) {
                channel.invokeMethod("stopped", commandCount)
            }
        }
    }

    private fun sendEvent(value: String?) {
        val pending = synchronized(listenerLock) {
            if (!isEngineAttached || !isInitialized) return
            if (isForeground) {
                dispatchEventsLocked(listOf(value))
                return
            }
            value
        }
        val filtered = filterBackgroundEvent(pending) ?: return
        synchronized(listenerLock) {
            if (!isEngineAttached || !isInitialized) return
            if (isForeground) {
                dispatchEventsLocked(listOf(filtered))
            } else {
                eventBuffer.enqueue(filtered)
            }
        }
    }

    private fun dispatchEventsLocked(events: List<String?>) {
        if (events.isEmpty()) return
        scope.launch(Dispatchers.Main) {
            events.forEach { event ->
                channel.invokeMethod("event", event)
            }
        }
    }

    companion object {
        internal const val MAX_BUFFERED_EVENTS = 128
        private val TRANSIENT_EVENT_TYPES = setOf("log", "delay", "request", "dns")

        internal fun filterBackgroundEvent(value: String?): String? {
            if (value.isNullOrEmpty()) return null
            val root = runCatching { JsonParser.parseString(value) }.getOrNull() ?: return value
            if (root.isJsonObject) {
                val obj = root.asJsonObject
                if (obj.has("method")) {
                    val method = obj.get("method")
                        ?.takeIf { it.isJsonPrimitive && it.asJsonPrimitive.isString }
                        ?.asString
                    if (method != "message") return value
                    val arguments = obj.get("arguments") ?: return null
                    if (arguments.isJsonArray) {
                        val original = arguments.asJsonArray
                        val kept = filterEventArray(original)
                        if (kept.size() == 0) return null
                        if (kept.size() == original.size()) return value
                        obj.add("arguments", kept)
                        return obj.toString()
                    }
                    if (arguments.isJsonObject) {
                        return if (isTransientEvent(arguments)) null else value
                    }
                    return value
                }
                if (obj.has("type")) {
                    return if (isTransientEvent(obj)) null else value
                }
                return value
            }
            if (root.isJsonArray) {
                val original = root.asJsonArray
                val kept = filterEventArray(original)
                if (kept.size() == 0) return null
                if (kept.size() == original.size()) return value
                return kept.toString()
            }
            return value
        }

        private fun filterEventArray(array: JsonArray): JsonArray {
            val kept = JsonArray()
            for (item in array) {
                if (!isTransientEvent(item)) {
                    kept.add(item)
                }
            }
            return kept
        }

        private fun isTransientEvent(element: JsonElement): Boolean {
            if (!element.isJsonObject) return false
            val type = element.asJsonObject.get("type")
                ?.takeIf { it.isJsonPrimitive && it.asJsonPrimitive.isString }
                ?.asString
            return type in TRANSIENT_EVENT_TYPES
        }
    }
}

internal class BackgroundEventBuffer(
    private val maxSize: Int = ServicePlugin.MAX_BUFFERED_EVENTS,
) {
    private val queue = ArrayDeque<String>()

    fun enqueue(event: String) {
        while (queue.size >= maxSize) {
            queue.removeFirst()
        }
        queue.addLast(event)
    }

    fun drain(): List<String> {
        if (queue.isEmpty()) return emptyList()
        val drained = ArrayList<String>(queue.size)
        while (queue.isNotEmpty()) {
            drained.add(queue.removeFirst())
        }
        return drained
    }

    fun clear() {
        queue.clear()
    }
}
