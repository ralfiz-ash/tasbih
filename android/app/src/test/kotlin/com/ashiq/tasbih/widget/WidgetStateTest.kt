package com.ashiq.tasbih.widget

import org.json.JSONObject
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertSame
import org.junit.Assert.assertTrue
import org.junit.Test

class WidgetStateTest {
    private val today = "2026-12-28"
    private val snapshot = JSONObject(
        """{"date": "$today", "language": "en", "counters": [
            {"id": 1, "title": "A", "total": 10, "today": 4, "goal": 33, "usedAt": 1},
            {"id": 2, "title": "B", "arabic": "ب", "total": 99999999, "today": 0, "usedAt": 2}
        ]}""",
    )
    private var ids = 0

    private fun WidgetState.tap(id: Long, day: String = today) = counted(id, day) { "id${ids++}" }

    @Test
    fun `adds waiting counts to the snapshot`() {
        val state = WidgetState(snapshot, emptyList()).tap(1).tap(1).tap(2)
        assertEquals(DhikrView(1, "A", null, 12, 6, 33), state.dhikr(1, today))
        assertEquals(100000000L, state.dhikr(2, today)!!.total)
        // One entry for each dhikr and day, however often it was tapped.
        assertEquals(listOf(2, 1), state.waiting.map { it.count })
    }

    @Test
    fun `a new day starts at zero and keeps the total`() {
        val state = WidgetState(snapshot, emptyList()).tap(1)
        val next = state.dhikr(1, "2026-12-29")!!
        assertEquals(0, next.today)
        assertEquals(11, next.total)
        assertEquals(1, state.tap(1, "2026-12-29").dhikr(1, "2026-12-29")!!.today)
    }

    @Test
    fun `counts made while the app records are kept`() {
        val handedOver = WidgetState(snapshot, emptyList()).tap(1).tap(1).sealed()
        val later = handedOver.tap(1)
        assertEquals(2, later.waiting.first().count)

        val applied = handedOver.waiting.map { it.id }.toSet()
        val recorded = JSONObject(snapshot.toString().replace("\"total\":10", "\"total\":12"))
        val after = later.published(recorded, applied)
        assertEquals(listOf(1), after.waiting.map { it.count })
        // The number shown does not jump.
        assertEquals(later.dhikr(1, today)!!.total, after.dhikr(1, today)!!.total)
    }

    @Test
    fun `does not count a deleted dhikr or before the first snapshot`() {
        val state = WidgetState(snapshot, emptyList())
        assertSame(state, state.tap(7))
        assertNull(state.dhikr(7, today))
        assertTrue(WidgetState(null, emptyList()).tap(1).waiting.isEmpty())
    }

    @Test
    fun `offers the most recently used dhikr first`() {
        assertEquals(listOf(2L, 1L), WidgetState(snapshot, emptyList()).dhikr(today).map { it.id })
    }

    @Test
    fun `waiting counts survive storage`() {
        val waiting = WidgetState(snapshot, emptyList()).tap(1).sealed().tap(1).waiting
        assertEquals(waiting, WidgetState.waitingFromJson(WidgetState.waitingToJson(waiting)))
    }

    @Test
    fun `large counts fit on one line`() {
        val text = WidgetText.number("en", 999_999_999)
        assertEquals("999,999,999", text)
        val size = WidgetText.sizeFor(text, 122f, 38f)
        assertTrue(size in 14f..20f)
        assertEquals(38f, WidgetText.sizeFor("7", 122f, 38f))
    }

    @Test
    fun `leaves out the goal only when it cannot be read`() {
        fun text(today: Long, goal: Long?) = WidgetText.todayText(
            "Today", "%1 / %2", "en", DhikrView(1, "", null, 0, today, goal), 122f, 11f,
        )
        assertEquals("Today 5", text(5, null))
        assertEquals("Today 5 / 33", text(5, 33))
        assertEquals("Today 1,234,567", text(1_234_567, 1_000_000))
    }

    @Test
    fun `is complete only when the goal is reached`() {
        assertEquals(99, WidgetText.percent(999, 1000))
        assertEquals(100, WidgetText.percent(1500, 1000))
    }
}
