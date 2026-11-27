package com.qurat.glassform.widgets

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.Intent
import android.os.Bundle
import android.widget.RemoteViews
import com.qurat.glassform.MainActivity
import com.qurat.glassform.R

/**
 * Shared behaviour for all Glassform widgets: resolve the design for each
 * placed instance, size it, render, and open the app on tap. Subclasses only
 * build their [RemoteViews].
 */
abstract class BaseGlassWidget : AppWidgetProvider() {
    abstract val kind: WidgetKind

    protected abstract fun buildViews(
        context: Context,
        design: WidgetDesign,
        sizing: WidgetSizing,
    ): RemoteViews

    override fun onUpdate(context: Context, manager: AppWidgetManager, appWidgetIds: IntArray) {
        appWidgetIds.forEach { update(context, manager, it) }
    }

    override fun onAppWidgetOptionsChanged(
        context: Context,
        manager: AppWidgetManager,
        appWidgetId: Int,
        newOptions: Bundle,
    ) {
        update(context, manager, appWidgetId)
    }

    override fun onDeleted(context: Context, appWidgetIds: IntArray) {
        val store = WidgetDataStore(context)
        appWidgetIds.forEach(store::forget)
    }

    fun update(context: Context, manager: AppWidgetManager, appWidgetId: Int) {
        val design = WidgetDataStore(context).resolve(appWidgetId, kind)
        val sizing = WidgetSizing.of(context, manager, appWidgetId)
        val views = buildViews(context, design, sizing)
        views.setOnClickPendingIntent(R.id.widget_root, openAppIntent(context, appWidgetId))
        manager.updateAppWidget(appWidgetId, views)
    }

    private fun openAppIntent(context: Context, appWidgetId: Int): PendingIntent {
        val intent = Intent(context, MainActivity::class.java)
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
        return PendingIntent.getActivity(
            context,
            appWidgetId,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
    }
}
