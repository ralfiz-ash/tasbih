package com.ashiq.tasbih.widget

import java.text.NumberFormat
import java.util.Locale

/** Counts and text sizes, the same way the app shows them. */
object WidgetText {
    /** Average width of a digit or separator compared with the text size, with some reserve. */
    private const val CHARACTER_WIDTH = 0.6f

    fun number(language: String, value: Long): String {
        val locale = if (language == "ar") "ar-EG-u-nu-arab" else language.ifEmpty { "en" }
        return NumberFormat.getIntegerInstance(Locale.forLanguageTag(locale)).format(value)
    }

    /** The largest size up to [largest] at which [text] fits into [width] on one line. */
    fun sizeFor(text: String, width: Float, largest: Float): Float =
        minOf(largest, width / (text.length.coerceAtLeast(1) * CHARACTER_WIDTH))

    /** Leaves the goal out when both numbers would be too small to read. */
    fun todayText(
        label: String,
        goalPattern: String,
        language: String,
        view: DhikrView,
        width: Float,
        smallest: Float,
    ): String {
        val count = number(language, view.today)
        val short = "$label $count"
        if (view.goal == null) return short
        val full = "$label " +
            goalPattern.replace("%1", count).replace("%2", number(language, view.goal))
        return if (sizeFor(full, width, Float.MAX_VALUE) >= smallest) full else short
    }

    /** From 0 to 100; 100 only when the goal is reached. */
    fun percent(count: Long, goal: Long): Int =
        if (count >= goal) 100 else (count * 100 / goal).toInt()
}
