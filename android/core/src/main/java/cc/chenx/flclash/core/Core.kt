package cc.chenx.flclash.core

import java.net.InetAddress
import java.net.InetSocketAddress
import java.net.URI
import org.json.JSONObject

object Core {
    private external fun startTun(
        fd: Int,
        cb: TunInterface,
        options: String,
    ): Boolean

    data class TunOptions(
        val stack: String,
        val address: String,
        val dns: String,
        val mtu: Int,
        val disableIcmpForwarding: Boolean,
        val endpointIndependentNat: Boolean,
        val congestionController: String,
        val forwardMulticast: Boolean = false,
    ) {
        fun toJson(): String = JSONObject()
            .put("stack", stack)
            .put("address", address)
            .put("dns", dns)
            .put("mtu", mtu)
            .put("disableIcmpForwarding", disableIcmpForwarding)
            .put("endpointIndependentNat", endpointIndependentNat)
            .put("congestionController", congestionController)
            .put("forwardMulticast", forwardMulticast)
            .toString()
    }

    external fun forceGC()

    external fun updateDNS(
        dns: String,
    )

    external fun updateNetwork(
        interfaceName: String,
        gateway: String,
    )

    private fun parseInetSocketAddress(address: String): InetSocketAddress {
        val uri = URI("tcp://$address")
        val host = requireNotNull(uri.host) { "Missing host in address: $address" }
        require(uri.port >= 0) { "Missing port in address: $address" }
        return InetSocketAddress(InetAddress.getByName(host), uri.port)
    }

    fun startTun(
        fd: Int,
        protect: (Int) -> Boolean,
        resolveUid: (protocol: Int, source: InetSocketAddress, target: InetSocketAddress) -> Int,
        resolvePackage: (uid: Int) -> String,
        options: TunOptions,
    ): Boolean {
        return startTun(
            fd,
            object : TunInterface {
                override fun protect(fd: Int): Boolean = protect(fd)

                override fun resolveUid(
                    protocol: Int,
                    source: String,
                    target: String,
                ): Int {
                    return resolveUid(
                        protocol,
                        parseInetSocketAddress(source),
                        parseInetSocketAddress(target),
                    )
                }

                override fun resolvePackage(uid: Int): String = resolvePackage(uid)
            },
            options.toJson(),
        )
    }

    private external fun invokeMethod(
        data: String,
        cb: InvokeInterface,
    )

    fun invokeMethod(
        data: String,
        cb: (result: String?) -> Unit,
    ) {
        invokeMethod(
            data,
            object : InvokeInterface {
                override fun onResult(result: String?) {
                    cb(result)
                }
            },
        )
    }

    private external fun setEventListener(cb: InvokeInterface?)

    fun updateEventListener(
        callback: ((result: String?) -> Unit)?,
    ) {
        if (callback == null) {
            setEventListener(null)
        } else {
            setEventListener(
                object : InvokeInterface {
                    override fun onResult(result: String?) {
                        callback(result)
                    }
                },
            )
        }
    }

    fun quickSetup(
        initParamsString: String,
        setupParamsString: String,
        callback: (result: String?) -> Unit,
    ) {
        quickSetup(
            initParamsString,
            setupParamsString,
            object : InvokeInterface {
                override fun onResult(result: String?) {
                    callback(result)
                }
            },
        )
    }

    private external fun quickSetup(
        initParamsString: String,
        setupParamsString: String,
        cb: InvokeInterface,
    )

    external fun stopTun()

    external fun startListener()

    external fun stopListener()

    external fun getTraffic(onlyStatisticsProxy: Boolean): String

    external fun getTotalTraffic(onlyStatisticsProxy: Boolean): String

    init {
        System.loadLibrary("core")
    }
}
