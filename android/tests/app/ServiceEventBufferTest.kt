package cc.chenx.flclash.plugins

import com.google.gson.JsonParser
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class ServiceEventBufferTest {
    @Test
    fun `drops transient single event envelopes`() {
        listOf("log", "delay", "request", "dns").forEach { type ->
            val envelope = """{"method":"message","arguments":{"type":"$type","data":{}}}"""
            assertNull(ServicePlugin.filterBackgroundEvent(envelope))
            assertNull(ServicePlugin.filterBackgroundEvent("""{"type":"$type","data":{}}"""))
        }
    }

    @Test
    fun `preserves state single event envelopes unchanged`() {
        val loaded = """{"method":"message","arguments":{"type":"loaded","data":"provider"}}"""
        val geo = """{"method":"message","arguments":{"type":"geoUpdate","data":{"type":"geoip","updating":false}}}"""
        val crash = """{"method":"message","arguments":{"type":"crash","data":"boom"}}"""

        assertEquals(loaded, ServicePlugin.filterBackgroundEvent(loaded))
        assertEquals(geo, ServicePlugin.filterBackgroundEvent(geo))
        assertEquals(crash, ServicePlugin.filterBackgroundEvent(crash))
    }

    @Test
    fun `filters transient entries from batched message envelopes`() {
        val batch = """{"method":"message","arguments":[{"type":"log","data":"a"},{"type":"geoUpdate","data":{"type":"geosite","updating":false}},{"type":"delay","data":{}},{"type":"loaded","data":"rules"},{"type":"request","data":{}},{"type":"dns","data":{}}]}"""

        val filtered = ServicePlugin.filterBackgroundEvent(batch)
        val parsed = JsonParser.parseString(filtered).asJsonObject
        val args = parsed.getAsJsonArray("arguments")

        assertEquals("message", parsed.get("method").asString)
        assertEquals(2, args.size())
        assertEquals("geoUpdate", args[0].asJsonObject.get("type").asString)
        assertEquals("loaded", args[1].asJsonObject.get("type").asString)
    }

    @Test
    fun `drops batch envelope when every entry is transient`() {
        val batch = """{"method":"message","arguments":[{"type":"log","data":"a"},{"type":"dns","data":"b"}]}"""

        assertNull(ServicePlugin.filterBackgroundEvent(batch))
    }

    @Test
    fun `keeps raw array batches filtered and drops empty ones`() {
        val mixed = """[{"type":"log","data":"a"},{"type":"loaded","data":"p"}]"""
        val allTransient = """[{"type":"delay","data":"a"},{"type":"request","data":"b"}]"""

        val filtered = JsonParser.parseString(ServicePlugin.filterBackgroundEvent(mixed)).asJsonArray
        assertEquals(1, filtered.size())
        assertEquals("loaded", filtered[0].asJsonObject.get("type").asString)
        assertNull(ServicePlugin.filterBackgroundEvent(allTransient))
    }

    @Test
    fun `preserves non-message methods and malformed payloads while dropping empty input`() {
        val other = """{"method":"other","arguments":{"type":"log"}}"""
        val malformed = "{not-json"

        assertEquals(other, ServicePlugin.filterBackgroundEvent(other))
        assertEquals(malformed, ServicePlugin.filterBackgroundEvent(malformed))
        assertNull(ServicePlugin.filterBackgroundEvent(null))
        assertNull(ServicePlugin.filterBackgroundEvent(""))
    }

    @Test
    fun `buffer preserves fifo order and evicts oldest past capacity`() {
        val buffer = BackgroundEventBuffer(maxSize = 3)
        buffer.enqueue("e1")
        buffer.enqueue("e2")
        buffer.enqueue("e3")
        buffer.enqueue("e4")

        assertEquals(listOf("e2", "e3", "e4"), buffer.drain())
        assertEquals(emptyList<String>(), buffer.drain())
    }

    @Test
    fun `buffer clear discards queued events`() {
        val buffer = BackgroundEventBuffer(maxSize = 4)
        buffer.enqueue("e1")
        buffer.enqueue("e2")
        buffer.clear()

        assertEquals(emptyList<String>(), buffer.drain())
    }
}
