package com.qurat.glassform.widgets

import android.content.Context
import android.text.format.DateFormat
import android.util.TypedValue
import android.view.Gravity
import android.widget.RemoteViews
import com.qurat.glassform.R
import java.util.Locale

/** Helpers for building self-updating TextClock views inside RemoteViews. */
object WidgetText {
    fun horizontalGravity(alignment: Alignment): Int = when (alignment) {
        Alignment.START -> Gravity.START
        Alignment.CENTER -> Gravity.CENTER_HORIZONTAL
        Alignment.END -> Gravity.END
    }

    /** Time pattern pair (12h, 24h) honouring the design's time format. */
    fun timePatterns(options: ClockOptions): Pair<String, String> {
        val seconds = if (options.showSeconds) ":ss" else ""
        val h12 = "h:mm$seconds a"
        val h24 = "HH:mm$seconds"
        return when (options.timeFormat) {
            TimeFormat.SYSTEM -> h12 to h24
            TimeFormat.H12 -> h12 to h12
            TimeFormat.H24 -> h24 to h24
        }
    }

    fun localizedPattern(skeleton: String): String =
        DateFormat.getBestDateTimePattern(Locale.getDefault(), skeleton)

    /**
     * A TextClock showing [pattern12]/[pattern24] in [typography]'s face.
     * [sizeDp] is shrunk so [maxChars] glyphs fit [maxWidthDp].
     */
    fun textClock(
        context: Context,
        typography: Typography,
        pattern12: String,
        pattern24: String,
        color: Int,
        sizeDp: Float,
        maxWidthDp: Float,
        alignment: Alignment,
    ): RemoteViews {
        val maxChars = maxOf(renderedLength(pattern12), renderedLength(pattern24)).coerceAtLeast(1)
        val fitted = minOf(sizeDp, maxWidthDp / (maxChars * GLYPH_WIDTH_EM))
        return RemoteViews(context.packageName, WidgetTypefaces.textClockLayout(typography)).apply {
            setCharSequence(R.id.clock_text, "setFormat12Hour", pattern12)
            setCharSequence(R.id.clock_text, "setFormat24Hour", pattern24)
            setTextColor(R.id.clock_text, color)
            setTextViewTextSize(R.id.clock_text, TypedValue.COMPLEX_UNIT_DIP, fitted)
            setInt(R.id.clock_text, "setGravity", horizontalGravity(alignment))
        }
    }

    /**
     * Longest text [pattern] produces in the current locale. Pattern length
     * isn't enough: "h:mm a" is 6 characters but renders "12:58 PM" (8), and
     * some locales use longer day periods ("p. m."). Undercounting made the
     * text wrap, and with maxLines=1 the "PM" line was hidden.
     */
    fun renderedLength(pattern: String, locale: Locale = Locale.getDefault()): Int {
        val format = java.text.SimpleDateFormat(pattern, locale)
        val samples = listOf(
            java.util.GregorianCalendar(2026, 0, 1, 0, 58, 58),
            java.util.GregorianCalendar(2026, 0, 1, 12, 58, 58),
            java.util.GregorianCalendar(2026, 0, 1, 23, 58, 58),
        )
        return samples.maxOf { format.format(it.time).length }
    }

    /** Average glyph width relative to font size for digits and Latin text. */
    private const val GLYPH_WIDTH_EM = 0.58f
}

/** Converts dp to px for padding calls. */
fun Context.dpToPx(dp: Float): Int = (dp * resources.displayMetrics.density).toInt()
