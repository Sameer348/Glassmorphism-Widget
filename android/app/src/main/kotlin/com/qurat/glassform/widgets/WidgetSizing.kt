package com.qurat.glassform.widgets

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.res.Configuration
import kotlin.math.min
import kotlin.math.roundToInt

/**
 * The space a placed widget actually has, plus the factor that maps the
 * design's reference canvas (same as Flutter's `WidgetSize.referenceSize`)
 * onto it. Layout code works in reference units, then multiplies by [fit].
 */
data class WidgetSizing(
    val widthDp: Float,
    val heightDp: Float,
    val bucket: Bucket,
    val density: Float,
) {
    enum class Bucket(val refWidth: Float, val refHeight: Float) {
        SMALL(170f, 170f),
        MEDIUM(364f, 170f),
        LARGE(364f, 382f),
    }

    /** Reference-to-actual scale so content keeps its proportions. */
    val fit: Float get() = min(widthDp / bucket.refWidth, heightDp / bucket.refHeight)

    val isWide: Boolean get() = bucket == Bucket.MEDIUM

    /** Bitmap size, capped to stay well under RemoteViews' memory limit. */
    fun bitmapSize(): Pair<Int, Int> {
        val scale = min(density, MAX_BITMAP_SIDE / maxOf(widthDp, heightDp))
        return (widthDp * scale).roundToInt().coerceAtLeast(1) to
            (heightDp * scale).roundToInt().coerceAtLeast(1)
    }

    companion object {
        private const val MAX_BITMAP_SIDE = 720f

        fun of(context: Context, manager: AppWidgetManager, appWidgetId: Int): WidgetSizing {
            val options = manager.getAppWidgetOptions(appWidgetId)
            val portrait = context.resources.configuration.orientation !=
                Configuration.ORIENTATION_LANDSCAPE
            // Launchers report min width/max height for portrait, the reverse for landscape.
            val width = options.getInt(
                if (portrait) AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH
                else AppWidgetManager.OPTION_APPWIDGET_MAX_WIDTH,
            ).takeIf { it > 0 } ?: 110
            val height = options.getInt(
                if (portrait) AppWidgetManager.OPTION_APPWIDGET_MAX_HEIGHT
                else AppWidgetManager.OPTION_APPWIDGET_MIN_HEIGHT,
            ).takeIf { it > 0 } ?: 110
            return from(width.toFloat(), height.toFloat(), context.resources.displayMetrics.density)
        }

        fun from(widthDp: Float, heightDp: Float, density: Float): WidgetSizing {
            val bucket = when {
                widthDp / heightDp >= 1.6f -> Bucket.MEDIUM
                widthDp >= 250f && heightDp >= 250f -> Bucket.LARGE
                else -> Bucket.SMALL
            }
            return WidgetSizing(widthDp, heightDp, bucket, density)
        }
    }
}
