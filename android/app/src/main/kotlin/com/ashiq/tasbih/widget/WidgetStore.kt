package com.ashiq.tasbih.widget

import android.content.Context
import android.content.SharedPreferences
import org.json.JSONObject
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/**
 * Storage shared by the app and its widgets, which run in the same process.
 *
 * Changes are made one at a time and written to disk before they return, so a tap survives the
 * process being stopped right after it.
 */
object WidgetStore {
    private const val SNAPSHOT = "snapshot"
    private const val WAITING = "waiting"
    private const val DHIKR = "dhikr."
    private const val HIDE_ARABIC = "hide_arabic."

    fun read(context: Context): WidgetState = synchronized(this) {
        val stored = preferences(context)
        WidgetState(
            snapshot = stored.getString(SNAPSHOT, null)?.let(::JSONObject),
            waiting = WidgetState.waitingFromJson(stored.getString(WAITING, null) ?: "[]"),
        )
    }

    /** Returns the state after [change]. */
    fun update(context: Context, change: (WidgetState) -> WidgetState): WidgetState =
        synchronized(this) {
            val before = read(context)
            val after = change(before)
            if (after !== before) {
                preferences(context).edit()
                    .putString(SNAPSHOT, after.snapshot?.toString())
                    .putString(WAITING, WidgetState.waitingToJson(after.waiting))
                    .commit()
            }
            after
        }

    /** The dhikr chosen for a widget; null before one is chosen. */
    fun chosenDhikr(context: Context, widgetId: Int): Long? =
        preferences(context).getLong(DHIKR + widgetId, -1).takeIf { it >= 0 }

    fun showsArabic(context: Context, widgetId: Int): Boolean =
        !preferences(context).getBoolean(HIDE_ARABIC + widgetId, false)

    fun configure(context: Context, widgetId: Int, dhikr: Long, showArabic: Boolean) {
        preferences(context).edit()
            .putLong(DHIKR + widgetId, dhikr)
            .putBoolean(HIDE_ARABIC + widgetId, !showArabic)
            .commit()
    }

    fun forget(context: Context, widgetIds: IntArray) {
        val edit = preferences(context).edit()
        for (id in widgetIds) edit.remove(DHIKR + id).remove(HIDE_ARABIC + id)
        edit.apply()
    }

    /** Widgets get new ids when a backup is restored on another phone. */
    fun moveWidgets(context: Context, oldIds: IntArray, newIds: IntArray) {
        val chosen = oldIds.map { chosenDhikr(context, it) to showsArabic(context, it) }
        forget(context, oldIds)
        chosen.zip(newIds.toList()).forEach { (choice, newId) ->
            choice.first?.let { configure(context, newId, it, choice.second) }
        }
    }

    /** Today on the phone as `YYYY-MM-DD`, always in the Gregorian calendar, as in the database. */
    fun today(): String = SimpleDateFormat("yyyy-MM-dd", Locale.US).format(Date())

    private fun preferences(context: Context): SharedPreferences =
        context.getSharedPreferences("home_widget", Context.MODE_PRIVATE)
}
