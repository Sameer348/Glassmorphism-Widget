package com.qurat.glassform.bridge

import android.Manifest
import android.app.Activity
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import com.qurat.glassform.services.CalendarService
import com.qurat.glassform.services.PhotoStore
import com.qurat.glassform.widgets.WidgetDataStore
import com.qurat.glassform.widgets.WidgetKind
import com.qurat.glassform.widgets.WidgetUpdateManager
import com.qurat.glassform.widgets.configure.PinResultReceiver
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

/**
 * In-process channel between Flutter and the widget layer. Carries only
 * widget designs and widget ids; nothing here touches the network.
 */
class FlutterWidgetBridge(
    private val context: Context,
    private val activity: Activity,
) : MethodChannel.MethodCallHandler {
    private var pendingCalendarResult: MethodChannel.Result? = null

    fun attach(messenger: BinaryMessenger) {
        MethodChannel(messenger, CHANNEL).setMethodCallHandler(this)
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "syncDesigns" -> {
                val json = call.argument<String>("document")
                if (json == null) {
                    result.error("bad_args", "Missing document", null)
                    return
                }
                val store = WidgetDataStore(context)
                // Same designs as the widgets already have (e.g. every app
                // launch): skip re-rendering every widget bitmap.
                if (!store.saveDesignsDocument(json)) {
                    result.success(null)
                    return
                }
                // Delete photo copies no saved design uses any more.
                PhotoStore.prune(context, store.designs().values.flatMap { it.photo.photos }.toSet())
                WidgetUpdateManager.updateAll(context)
                result.success(null)
            }
            "placedWidgets" -> {
                val store = WidgetDataStore(context)
                result.success(
                    WidgetUpdateManager.placedWidgets(context).map { (id, kind) ->
                        mapOf(
                            "appWidgetId" to id,
                            "kind" to kind.id,
                            "designId" to store.assignedDesignId(id),
                        )
                    },
                )
            }
            "canRequestPin" -> result.success(
                AppWidgetManager.getInstance(context).isRequestPinAppWidgetSupported,
            )
            "requestPin" -> result.success(
                requestPin(call.argument("kind"), call.argument("designId")),
            )
            "assignDesign" -> {
                val id = call.argument<Int>("appWidgetId")
                // Only act on widgets that are actually ours.
                if (id == null || WidgetUpdateManager.kindOf(context, id) == null) {
                    result.success(false)
                } else {
                    WidgetDataStore(context).assign(id, call.argument<String>("designId"))
                    WidgetUpdateManager.updateInstance(context, id)
                    result.success(true)
                }
            }
            "photoDirectory" -> result.success(PhotoStore.directory(context).absolutePath)
            "importPhoto" -> {
                val path = call.argument<String>("path")
                if (path == null) {
                    result.error("bad_args", "Missing path", null)
                } else {
                    // Decoding can take a moment; keep it off the main thread.
                    Thread {
                        val name = runCatching { PhotoStore.import(context, path) }.getOrNull()
                        activity.runOnUiThread {
                            if (name != null) result.success(name)
                            else result.error("import_failed", "Could not import photo", null)
                        }
                    }.start()
                }
            }
            "calendarAccess" -> result.success(calendarAccess())
            "requestCalendarAccess" -> requestCalendarAccess(result)
            else -> result.notImplemented()
        }
    }

    private val prefs get() = context.getSharedPreferences("glassform_permissions", Context.MODE_PRIVATE)

    private fun calendarAccess(): String = when {
        CalendarService.hasAccess(context) -> "granted"
        !prefs.getBoolean(KEY_CALENDAR_ASKED, false) -> "notDetermined"
        // After a denial Android still lets apps ask again until "Don't ask again".
        activity.shouldShowRequestPermissionRationale(Manifest.permission.READ_CALENDAR) -> "notDetermined"
        else -> "denied"
    }

    private fun requestCalendarAccess(result: MethodChannel.Result) {
        if (CalendarService.hasAccess(context)) {
            result.success("granted")
            return
        }
        pendingCalendarResult?.success(calendarAccess())
        pendingCalendarResult = result
        prefs.edit().putBoolean(KEY_CALENDAR_ASKED, true).apply()
        activity.requestPermissions(arrayOf(Manifest.permission.READ_CALENDAR), REQUEST_CALENDAR)
    }

    /** Forwarded from [com.qurat.glassform.MainActivity]. */
    fun onRequestPermissionsResult(requestCode: Int) {
        if (requestCode != REQUEST_CALENDAR) return
        pendingCalendarResult?.success(calendarAccess())
        pendingCalendarResult = null
        WidgetUpdateManager.update(context, WidgetKind.CALENDAR)
    }

    private fun requestPin(kindId: String?, designId: String?): Boolean {
        val kind = WidgetKind.fromId(kindId) ?: return false
        val manager = AppWidgetManager.getInstance(context)
        if (!manager.isRequestPinAppWidgetSupported) return false
        val callbackIntent = Intent(context, PinResultReceiver::class.java)
            .putExtra(PinResultReceiver.EXTRA_DESIGN_ID, designId)
        // Mutable: the launcher adds EXTRA_APPWIDGET_ID. The intent is explicit.
        val callback = PendingIntent.getBroadcast(
            context,
            designId.hashCode(),
            callbackIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_MUTABLE,
        )
        return manager.requestPinAppWidget(ComponentName(context, kind.provider), null, callback)
    }

    companion object {
        const val CHANNEL = "com.qurat.glassform/widgets"
        private const val REQUEST_CALENDAR = 4101
        private const val KEY_CALENDAR_ASKED = "calendar_asked"
    }
}
