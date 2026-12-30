package com.ashiq.tasbih.widget

import org.json.JSONArray
import org.json.JSONObject

/** Counts of one dhikr on one day that the app has not recorded yet. */
data class WaitingCount(
    val id: String,
    val counterId: Long,
    val date: String,
    val count: Int,
    /** Handed over to the app. It never changes again, so the app can recognize it by its id. */
    val sealed: Boolean = false,
)

/** What a widget shows for one dhikr. */
data class DhikrView(
    val id: Long,
    val title: String,
    val arabic: String?,
    val total: Long,
    val today: Long,
    val goal: Long?,
)

/**
 * The [snapshot] published by the app and the counts [waiting] for it.
 *
 * Contains no counting rules: goals, history and undo stay in the app. The waiting counts are only
 * added to the numbers shown until the app has recorded them.
 */
class WidgetState(val snapshot: JSONObject?, val waiting: List<WaitingCount>) {
    val language: String get() = snapshot?.optString("language").orEmpty()
    val appearance: String get() = snapshot?.optString("appearance").orEmpty()

    fun label(key: String): String = snapshot?.optJSONObject("labels")?.optString(key).orEmpty()

    /** Every dhikr, the most recently used first. */
    fun dhikr(today: String): List<DhikrView> =
        counters().sortedByDescending { it.optLong("usedAt") }.map { view(it, today) }

    /** Null when the dhikr does not exist (any more). */
    fun dhikr(id: Long, today: String): DhikrView? =
        counters().firstOrNull { it.getLong("id") == id }?.let { view(it, today) }

    /** Adds one count on [today]. Unchanged when the dhikr does not exist. */
    fun counted(id: Long, today: String, newId: () -> String): WidgetState {
        if (dhikr(id, today) == null) return this
        val open = waiting.indexOfFirst { it.counterId == id && it.date == today && !it.sealed }
        val next = waiting.toMutableList()
        if (open < 0) {
            next += WaitingCount(newId(), id, today, 1)
        } else {
            next[open] = next[open].copy(count = next[open].count + 1)
        }
        return WidgetState(snapshot, next)
    }

    fun sealed() = WidgetState(snapshot, waiting.map { it.copy(sealed = true) })

    fun published(snapshot: JSONObject, applied: Set<String>) =
        WidgetState(snapshot, waiting.filterNot { it.id in applied })

    private fun counters(): List<JSONObject> {
        val array = snapshot?.optJSONArray("counters") ?: return emptyList()
        return List(array.length()) { array.getJSONObject(it) }
    }

    private fun view(json: JSONObject, today: String): DhikrView {
        val id = json.getLong("id")
        val added = waiting.filter { it.counterId == id }
        // The snapshot may be from an earlier day.
        val counted = if (snapshot?.optString("date") == today) json.getLong("today") else 0
        return DhikrView(
            id = id,
            title = json.getString("title"),
            arabic = if (json.has("arabic")) json.getString("arabic") else null,
            total = json.getLong("total") + added.sumOf { it.count },
            today = counted + added.filter { it.date == today }.sumOf { it.count },
            goal = if (json.has("goal")) json.getLong("goal") else null,
        )
    }

    companion object {
        fun waitingToJson(waiting: List<WaitingCount>): String =
            JSONArray(
                waiting.map {
                    JSONObject()
                        .put("id", it.id)
                        .put("counterId", it.counterId)
                        .put("date", it.date)
                        .put("count", it.count)
                        .put("sealed", it.sealed)
                },
            ).toString()

        fun waitingFromJson(json: String): List<WaitingCount> {
            val array = JSONArray(json)
            return List(array.length()) {
                val item = array.getJSONObject(it)
                WaitingCount(
                    id = item.getString("id"),
                    counterId = item.getLong("counterId"),
                    date = item.getString("date"),
                    count = item.getInt("count"),
                    sealed = item.getBoolean("sealed"),
                )
            }
        }
    }
}
