package com.qurat.glassform.widgets

import android.content.Context

/**
 * App-private storage for widget data. Holds the designs Flutter syncs and
 * which design each placed widget shows. Never leaves the device.
 */
class WidgetDataStore(context: Context) {
    private val prefs = context.applicationContext
        .getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)

    /** Saves [json]; returns false (and writes nothing) if it is unchanged. */
    fun saveDesignsDocument(json: String): Boolean {
        if (prefs.getString(KEY_DESIGNS, null) == json) return false
        prefs.edit().putString(KEY_DESIGNS, json).apply()
        return true
    }

    fun designs(): Map<String, WidgetDesign> =
        WidgetDesignParser.parseDocument(prefs.getString(KEY_DESIGNS, null))

    fun designsFor(kind: WidgetKind): List<WidgetDesign> =
        designs().values.filter(kind::accepts)

    fun assign(appWidgetId: Int, designId: String?) {
        prefs.edit().apply {
            if (designId == null) remove(instanceKey(appWidgetId))
            else putString(instanceKey(appWidgetId), designId)
        }.apply()
    }

    fun assignedDesignId(appWidgetId: Int): String? =
        prefs.getString(instanceKey(appWidgetId), null)

    fun forget(appWidgetId: Int) {
        prefs.edit().remove(instanceKey(appWidgetId)).apply()
    }

    /** The assigned design if it still exists and fits [kind]; otherwise the default look. */
    fun resolve(appWidgetId: Int, kind: WidgetKind): WidgetDesign {
        val id = assignedDesignId(appWidgetId) ?: return kind.defaultDesign
        return designs()[id]?.takeIf(kind::accepts) ?: kind.defaultDesign
    }

    private fun instanceKey(appWidgetId: Int) = "instance_$appWidgetId"

    companion object {
        private const val PREFS_NAME = "glassform_widgets"
        private const val KEY_DESIGNS = "designs"
    }
}
