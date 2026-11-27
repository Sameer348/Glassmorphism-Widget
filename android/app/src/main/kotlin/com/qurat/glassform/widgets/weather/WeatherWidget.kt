package com.qurat.glassform.widgets.weather

import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context
import com.qurat.glassform.widgets.DirectionalCanvas
import android.widget.RemoteViews
import com.qurat.glassform.R
import com.qurat.glassform.services.WeatherService
import com.qurat.glassform.widgets.BaseGlassWidget
import com.qurat.glassform.widgets.GlassRenderer
import com.qurat.glassform.widgets.WidgetDataStore
import com.qurat.glassform.widgets.WidgetDesign
import com.qurat.glassform.widgets.WidgetKind
import com.qurat.glassform.widgets.WidgetSizing
import kotlin.concurrent.thread

/**
 * Weather for the design's chosen city. Renders cached data immediately,
 * then refreshes in the background (at most hourly, see [WeatherService]).
 * The system calls [onUpdate] hourly via `updatePeriodMillis`.
 */
class WeatherWidget : BaseGlassWidget() {
    override val kind = WidgetKind.WEATHER

    override fun onUpdate(context: Context, manager: AppWidgetManager, appWidgetIds: IntArray) {
        super.onUpdate(context, manager, appWidgetIds)
        val pending = goAsync()
        refresh(context, appWidgetIds) { pending.finish() }
    }

    override fun buildViews(context: Context, design: WidgetDesign, sizing: WidgetSizing): RemoteViews {
        val options = design.weather
        val data = if (options.hasPlace) {
            WeatherService.cached(context, options.latitude!!, options.longitude!!)
        } else {
            null
        }
        val bitmap = GlassRenderer.background(context, design, sizing)
        val failed = data == null && options.hasPlace &&
            WeatherService.recentlyFailed(context, options.latitude!!, options.longitude!!)
        WeatherRenderer.draw(
            DirectionalCanvas.create(context, bitmap), design, data, sizing,
            GlassRenderer.pxPerDp(sizing, bitmap.width),
            WeatherRenderer.Labels.from(context),
            failed,
        )
        return RemoteViews(context.packageName, R.layout.widget_battery).apply {
            setImageViewBitmap(R.id.widget_background, bitmap)
            setContentDescription(R.id.widget_root, WeatherRenderer.describe(context, design, data, failed))
        }
    }

    companion object {
        /** Fetches (if due) for each widget's place, then re-renders. Off the main thread. */
        fun refresh(context: Context, appWidgetIds: IntArray, onDone: () -> Unit = {}) {
            val app = context.applicationContext
            thread(name = "glassform-weather") {
                try {
                    val store = WidgetDataStore(app)
                    val manager = AppWidgetManager.getInstance(app)
                    val widget = WeatherWidget()
                    appWidgetIds.forEach { id ->
                        val options = store.resolve(id, WidgetKind.WEATHER).weather
                        if (options.hasPlace) {
                            WeatherService.load(app, options.latitude!!, options.longitude!!)
                        }
                        widget.update(app, manager, id)
                    }
                } finally {
                    onDone()
                }
            }
        }

        fun refreshAll(context: Context) {
            val ids = AppWidgetManager.getInstance(context)
                .getAppWidgetIds(ComponentName(context, WeatherWidget::class.java))
            if (ids.isNotEmpty()) refresh(context, ids)
        }
    }
}
