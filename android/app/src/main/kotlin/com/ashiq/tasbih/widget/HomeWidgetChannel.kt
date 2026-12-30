package com.ashiq.tasbih.widget

import android.content.Context
import android.content.Intent
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import org.json.JSONObject

/** The app's side of the widgets, used by `channel_home_widget_gateway.dart`. */
class HomeWidgetChannel(private val context: Context, messenger: BinaryMessenger) {
    private val channel = MethodChannel(messenger, "com.ashiq.tasbih/home_widget")
    private var link: String? = null

    init {
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "takeCounts" -> {
                    val state = WidgetStore.update(context) {
                        if (it.waiting.all(WaitingCount::sealed)) it else it.sealed()
                    }
                    result.success(WidgetState.waitingToJson(state.waiting))
                }

                "publish" -> {
                    publish(
                        call.argument<String>("snapshot")!!,
                        call.argument<List<String>>("applied")!!.toSet(),
                    )
                    result.success(null)
                }

                "takeLink" -> {
                    result.success(link)
                    link = null
                }

                else -> result.notImplemented()
            }
        }
        active = this
    }

    /** Refreshes the widgets only when something changed. */
    private fun publish(snapshot: String, applied: Set<String>) {
        var changed = true
        WidgetStore.update(context) {
            val next = JSONObject(snapshot)
            changed = applied.isNotEmpty() || it.snapshot?.toString() != next.toString()
            if (changed) it.published(next, applied) else it
        }
        if (changed) HomeWidgets.updateAll(context)
    }

    /** Remembers the link in [intent], if any, until Flutter asks for it. */
    fun open(intent: Intent) {
        // Reopening the app from the list of recent apps repeats the old intent.
        if (intent.flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY != 0) return
        link = intent.getStringExtra(LINK) ?: return
        channel.invokeMethod("opened", null)
    }

    fun onCounted() = channel.invokeMethod("counted", null)

    fun close() {
        channel.setMethodCallHandler(null)
        if (active === this) active = null
    }

    companion object {
        const val LINK = "home_widget_link"

        /** Null while the app is not running. */
        var active: HomeWidgetChannel? = null
            private set
    }
}
