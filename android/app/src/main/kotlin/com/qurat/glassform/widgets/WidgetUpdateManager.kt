package com.qurat.glassform.widgets

import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context

/** Re-renders placed widgets after their data changes. No polling. */
object WidgetUpdateManager {
    fun updateAll(context: Context) {
        WidgetKind.entries.forEach { update(context, it) }
        // Designs may have a new place: fetch (if due) off the main thread.
        com.qurat.glassform.widgets.weather.WeatherWidget.refreshAll(context)
    }

    fun update(context: Context, kind: WidgetKind) {
        val manager = AppWidgetManager.getInstance(context)
        val provider = providerFor(kind)
        manager.getAppWidgetIds(ComponentName(context, kind.provider))
            .forEach { provider.update(context, manager, it) }
    }

    fun updateInstance(context: Context, appWidgetId: Int) {
        val manager = AppWidgetManager.getInstance(context)
        val kind = kindOf(context, appWidgetId) ?: return
        providerFor(kind).update(context, manager, appWidgetId)
        if (kind == WidgetKind.WEATHER) {
            com.qurat.glassform.widgets.weather.WeatherWidget.refresh(context, intArrayOf(appWidgetId))
        }
    }

    fun kindOf(context: Context, appWidgetId: Int): WidgetKind? {
        val className = AppWidgetManager.getInstance(context)
            .getAppWidgetInfo(appWidgetId)?.provider?.className ?: return null
        return WidgetKind.entries.firstOrNull { it.provider.name == className }
    }

    /** Every placed Glassform widget, as (id, kind). */
    fun placedWidgets(context: Context): List<Pair<Int, WidgetKind>> {
        val manager = AppWidgetManager.getInstance(context)
        return WidgetKind.entries.flatMap { kind ->
            manager.getAppWidgetIds(ComponentName(context, kind.provider)).map { it to kind }
        }
    }

    private fun providerFor(kind: WidgetKind): BaseGlassWidget =
        kind.provider.getDeclaredConstructor().newInstance() as BaseGlassWidget
}
