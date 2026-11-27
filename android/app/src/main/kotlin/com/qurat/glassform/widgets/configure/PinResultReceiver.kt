package com.qurat.glassform.widgets.configure

import android.appwidget.AppWidgetManager
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import com.qurat.glassform.widgets.WidgetDataStore
import com.qurat.glassform.widgets.WidgetUpdateManager

/**
 * Called by the launcher after the user accepts a pin request from the app.
 * Links the new widget to the design the request was made for.
 */
class PinResultReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val appWidgetId = intent.getIntExtra(
            AppWidgetManager.EXTRA_APPWIDGET_ID,
            AppWidgetManager.INVALID_APPWIDGET_ID,
        )
        if (appWidgetId == AppWidgetManager.INVALID_APPWIDGET_ID) return
        WidgetDataStore(context).assign(appWidgetId, intent.getStringExtra(EXTRA_DESIGN_ID))
        WidgetUpdateManager.updateInstance(context, appWidgetId)
    }

    companion object {
        const val EXTRA_DESIGN_ID = "com.qurat.glassform.DESIGN_ID"
    }
}
