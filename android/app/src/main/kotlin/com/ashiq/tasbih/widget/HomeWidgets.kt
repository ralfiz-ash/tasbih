package com.ashiq.tasbih.widget

import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.BroadcastReceiver
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.res.Configuration
import android.os.Build
import android.os.Bundle
import android.util.SizeF
import android.view.View
import android.widget.RemoteViews
import com.ashiq.tasbih.MainActivity
import com.ashiq.tasbih.R
import java.util.Calendar
import java.util.Locale
import java.util.UUID

/** Shows one dhikr and counts it. */
class DhikrWidget : AppWidgetProvider() {
    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) =
        HomeWidgets.updateDhikr(context, manager, ids)

    override fun onAppWidgetOptionsChanged(
        context: Context,
        manager: AppWidgetManager,
        id: Int,
        options: Bundle,
    ) = HomeWidgets.updateDhikr(context, manager, intArrayOf(id))

    override fun onDeleted(context: Context, ids: IntArray) = WidgetStore.forget(context, ids)

    override fun onRestored(context: Context, oldIds: IntArray, newIds: IntArray) =
        WidgetStore.moveWidgets(context, oldIds, newIds)
}

/** Shows where the user stopped reading. Never changes the reading progress. */
class QuranWidget : AppWidgetProvider() {
    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) =
        HomeWidgets.updateQuran(context, manager, ids)

    override fun onAppWidgetOptionsChanged(
        context: Context,
        manager: AppWidgetManager,
        id: Int,
        options: Bundle,
    ) = HomeWidgets.updateQuran(context, manager, intArrayOf(id))
}

/** Counts once for each tap. Not exported, so other apps cannot count. */
class WidgetCountReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val id = intent.getLongExtra(DHIKR_ID, -1)
        WidgetStore.update(context) {
            it.counted(id, WidgetStore.today()) { UUID.randomUUID().toString() }
        }
        HomeWidgets.updateDhikr(context)
        HomeWidgetChannel.active?.onCounted()
    }

    companion object {
        const val DHIKR_ID = "dhikr_id"
    }
}

/** Starts a new day at midnight and after changes of the clock, and redraws after an app update. */
class WidgetRefreshReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) = HomeWidgets.updateAll(context)
}

object HomeWidgets {
    private const val PADDING = 14f

    fun updateAll(context: Context) {
        updateDhikr(context)
        val manager = AppWidgetManager.getInstance(context)
        updateQuran(context, manager, ids(context, manager, QuranWidget::class.java))
    }

    fun updateDhikr(context: Context) {
        val manager = AppWidgetManager.getInstance(context)
        updateDhikr(context, manager, ids(context, manager, DhikrWidget::class.java))
    }

    fun updateDhikr(context: Context, manager: AppWidgetManager, ids: IntArray) {
        if (ids.isEmpty()) return
        val state = WidgetStore.read(context)
        for (id in ids) {
            manager.updateAppWidget(id, sized(manager, id) { dhikrViews(context, state, id, it) })
        }
        refreshAtMidnight(context)
    }

    fun updateQuran(context: Context, manager: AppWidgetManager, ids: IntArray) {
        if (ids.isEmpty()) return
        val state = WidgetStore.read(context)
        for (id in ids) {
            manager.updateAppWidget(id, sized(manager, id) { quranViews(context, state, it) })
        }
    }

    private fun ids(context: Context, manager: AppWidgetManager, provider: Class<*>): IntArray =
        manager.getAppWidgetIds(ComponentName(context, provider))

    /** Builds the views for each size the launcher may show, such as portrait and landscape. */
    private fun sized(
        manager: AppWidgetManager,
        id: Int,
        build: (SizeF) -> RemoteViews,
    ): RemoteViews {
        val options = manager.getAppWidgetOptions(id)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            @Suppress("DEPRECATION")
            val sizes = options.getParcelableArrayList<SizeF>(AppWidgetManager.OPTION_APPWIDGET_SIZES)
            if (!sizes.isNullOrEmpty()) return RemoteViews(sizes.associateWith(build))
        }
        // The size in portrait.
        val width = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH)
        val height = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MAX_HEIGHT)
        return build(
            if (width > 0 && height > 0) SizeF(width.toFloat(), height.toFloat()) else SizeF(150f, 150f),
        )
    }

    private fun dhikrViews(
        context: Context,
        state: WidgetState,
        widgetId: Int,
        size: SizeF,
    ): RemoteViews {
        val today = WidgetStore.today()
        var chosen = WidgetStore.chosenDhikr(context, widgetId)
        if (chosen == null) {
            // Some launchers skip the choice. Saved, so that the widget keeps its dhikr.
            chosen = state.dhikr(today).firstOrNull()?.id
            if (chosen != null) WidgetStore.configure(context, widgetId, chosen, showArabic = true)
        }
        if (chosen == null) {
            val text = state.label("empty").ifEmpty { context.getString(R.string.widget_open_app) }
            return message(context, state, text, openApp(context, "app"))
        }
        val dhikr = state.dhikr(chosen, today)
            ?: return message(context, state, state.label("missing"), chooseDhikr(context, widgetId))

        // Wide or flat widgets have the button beside the text.
        val row = size.height < 110 || size.width >= 230
        val button = if (row) 60f else 0f
        val width = size.width - 2 * PADDING - if (row) button + 12 else 0f
        val language = state.language
        val total = WidgetText.number(language, dhikr.total)
        val largeText = context.resources.configuration.fontScale > 1.3f
        val roomy = size.height >= if (row) 130 else 150

        val views = RemoteViews(
            context.packageName,
            if (row) R.layout.widget_dhikr_row else R.layout.widget_dhikr,
        )
        applyLook(context, state, views)
        views.setTextViewText(R.id.widget_title, dhikr.title)
        val arabic = dhikr.arabic?.takeIf {
            it != dhikr.title && !largeText && (roomy || !row) &&
                WidgetStore.showsArabic(context, widgetId)
        }
        show(views, R.id.widget_arabic, arabic)

        views.setTextViewText(R.id.widget_total, total)
        setSize(views, R.id.widget_total, WidgetText.sizeFor(total, width, if (roomy) 38f else 26f))
        views.setContentDescription(R.id.widget_total, "${state.label("overall")} $total")

        val todayText = WidgetText.todayText(
            state.label("today"), state.label("goal"), language, dhikr, width, smallest = 11f,
        )
        views.setTextViewText(R.id.widget_today, todayText)
        setSize(views, R.id.widget_today, WidgetText.sizeFor(todayText, width, 14f))
        val goal = dhikr.goal
        if (goal != null && size.height >= 80) {
            views.setViewVisibility(R.id.widget_progress, View.VISIBLE)
            views.setProgressBar(
                R.id.widget_progress, 100, WidgetText.percent(dhikr.today, goal), false,
            )
        } else {
            views.setViewVisibility(R.id.widget_progress, View.GONE)
        }

        views.setContentDescription(
            R.id.widget_count, "${state.label("count")}, ${dhikr.title}",
        )
        views.setOnClickPendingIntent(android.R.id.background, openApp(context, "dhikr/${dhikr.id}"))
        views.setOnClickPendingIntent(
            R.id.widget_count,
            PendingIntent.getBroadcast(
                context,
                dhikr.id.hashCode(),
                Intent(context, WidgetCountReceiver::class.java)
                    .putExtra(WidgetCountReceiver.DHIKR_ID, dhikr.id)
                    // Counting is what the user waits for.
                    .addFlags(Intent.FLAG_RECEIVER_FOREGROUND),
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            ),
        )
        return views
    }

    private fun quranViews(context: Context, state: WidgetState, size: SizeF): RemoteViews {
        val reading = state.snapshot?.optJSONObject("reading")
        val views = RemoteViews(context.packageName, R.layout.widget_quran)
        setDirection(views, state)
        views.setOnClickPendingIntent(android.R.id.background, openApp(context, "quran"))
        if (reading == null) {
            views.setTextViewText(R.id.widget_title, context.getString(R.string.widget_quran))
            views.setTextViewText(R.id.widget_detail, context.getString(R.string.widget_open_app))
            views.setViewVisibility(R.id.widget_place, View.GONE)
            views.setViewVisibility(R.id.widget_khatm, View.GONE)
            return views
        }
        fun text(key: String) = reading.optString(key).ifEmpty { null }
        views.setTextViewText(R.id.widget_title, text("title"))
        show(views, R.id.widget_place, text("place"))
        show(views, R.id.widget_detail, text("detail")?.takeIf { size.height >= 90 })

        val khatm = reading.optJSONObject("khatm")?.takeIf { size.height >= 120 }
        views.setViewVisibility(R.id.widget_khatm, if (khatm == null) View.GONE else View.VISIBLE)
        if (khatm != null) {
            views.setTextViewText(R.id.widget_khatm_title, khatm.getString("title"))
            views.setTextViewText(R.id.widget_khatm_percent, khatm.getString("label"))
            views.setProgressBar(R.id.widget_progress, 100, khatm.getInt("percent"), false)
        }
        return views
    }

    private fun message(
        context: Context,
        state: WidgetState,
        text: String,
        onClick: PendingIntent,
    ): RemoteViews {
        val views = RemoteViews(context.packageName, R.layout.widget_message)
        applyLook(context, state, views)
        views.setTextViewText(R.id.widget_title, text)
        views.setOnClickPendingIntent(android.R.id.background, onClick)
        return views
    }

    /**
     * The layouts follow the theme of the phone by themselves. A theme chosen in the app needs
     * fixed colours.
     */
    private fun applyLook(context: Context, state: WidgetState, views: RemoteViews) {
        setDirection(views, state)
        val dark = when (state.appearance) {
            "dark" -> true
            "light" -> false
            else -> return
        }
        views.setInt(
            android.R.id.background,
            "setBackgroundResource",
            if (dark) R.drawable.widget_card_dark else R.drawable.widget_card_light,
        )
        val text = context.getColor(if (dark) R.color.widget_text_dark else R.color.widget_text_light)
        val muted =
            context.getColor(if (dark) R.color.widget_muted_dark else R.color.widget_muted_light)
        views.setTextColor(R.id.widget_title, text)
        if (views.layoutId == R.layout.widget_message) return
        views.setTextColor(R.id.widget_total, text)
        views.setTextColor(R.id.widget_arabic, muted)
        views.setTextColor(R.id.widget_today, muted)
        views.setInt(
            R.id.widget_count,
            "setBackgroundResource",
            if (dark) R.drawable.widget_button_dark else R.drawable.widget_button_light,
        )
    }

    /** The language of the app can differ from that of the phone. */
    private fun setDirection(views: RemoteViews, state: WidgetState) {
        if (state.language.isEmpty()) return
        val rtl = state.language == "ar"
        views.setInt(
            android.R.id.background,
            "setLayoutDirection",
            if (rtl) View.LAYOUT_DIRECTION_RTL else View.LAYOUT_DIRECTION_LTR,
        )
    }

    private fun show(views: RemoteViews, id: Int, text: String?) {
        views.setViewVisibility(id, if (text == null) View.GONE else View.VISIBLE)
        views.setTextViewText(id, text)
    }

    /** In dp, because the size is calculated to fit. */
    private fun setSize(views: RemoteViews, id: Int, size: Float) =
        views.setTextViewTextSize(id, android.util.TypedValue.COMPLEX_UNIT_DIP, size)

    /** Starts or resumes the app; [HomeWidgetChannel] passes the link on. */
    private fun openApp(context: Context, link: String): PendingIntent = PendingIntent.getActivity(
        context,
        // Intents that differ only in their extras would replace each other.
        link.hashCode(),
        Intent(context, MainActivity::class.java)
            .putExtra(HomeWidgetChannel.LINK, link)
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK),
        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
    )

    private fun chooseDhikr(context: Context, widgetId: Int): PendingIntent =
        PendingIntent.getActivity(
            context,
            widgetId,
            Intent(context, DhikrWidgetConfigActivity::class.java)
                .putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, widgetId)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TASK),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

    /** One alarm that does not wake the phone. Today's count starts again at zero then. */
    private fun refreshAtMidnight(context: Context) {
        val midnight = Calendar.getInstance().apply {
            add(Calendar.DAY_OF_YEAR, 1)
            set(Calendar.HOUR_OF_DAY, 0)
            set(Calendar.MINUTE, 0)
            set(Calendar.SECOND, 0)
            set(Calendar.MILLISECOND, 0)
        }
        context.getSystemService(AlarmManager::class.java).setWindow(
            AlarmManager.RTC,
            midnight.timeInMillis,
            10 * 60 * 1000L,
            PendingIntent.getBroadcast(
                context,
                0,
                Intent(context, WidgetRefreshReceiver::class.java),
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            ),
        )
    }

    /** [context] with the texts of the app's language instead of the phone's. */
    fun localized(context: Context): Context {
        val language = WidgetStore.read(context).language.ifEmpty { return context }
        val configuration = Configuration(context.resources.configuration)
        configuration.setLocale(Locale.forLanguageTag(language))
        return context.createConfigurationContext(configuration)
    }
}
