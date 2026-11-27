package com.qurat.glassform.widgets.configure

import android.app.Activity
import android.appwidget.AppWidgetManager
import android.content.Intent
import android.os.Bundle
import android.view.ViewGroup
import android.widget.Button
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextView
import com.qurat.glassform.MainActivity
import com.qurat.glassform.R
import com.qurat.glassform.widgets.WidgetDataStore
import com.qurat.glassform.widgets.WidgetUpdateManager
import com.qurat.glassform.widgets.dpToPx

/**
 * Lets the user choose which saved design a placed widget shows. Launched by
 * the launcher when a widget is added (Android 11 and below) or reconfigured.
 * Lightweight native UI so it opens instantly without starting Flutter.
 */
class WidgetConfigureActivity : Activity() {
    private var appWidgetId = AppWidgetManager.INVALID_APPWIDGET_ID

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Backing out must not add the widget.
        setResult(RESULT_CANCELED)
        appWidgetId = intent?.extras?.getInt(
            AppWidgetManager.EXTRA_APPWIDGET_ID,
            AppWidgetManager.INVALID_APPWIDGET_ID,
        ) ?: AppWidgetManager.INVALID_APPWIDGET_ID
        val kind = WidgetUpdateManager.kindOf(this, appWidgetId)
        if (appWidgetId == AppWidgetManager.INVALID_APPWIDGET_ID || kind == null) {
            finish()
            return
        }
        val store = WidgetDataStore(this)
        val designs = store.designsFor(kind)
        val current = store.assignedDesignId(appWidgetId)

        val column = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            val pad = dpToPx(20f)
            setPadding(pad, pad, pad, pad)
        }
        column.addView(TextView(this).apply {
            text = getString(R.string.configure_title)
            textSize = 20f
        })
        column.addView(TextView(this).apply {
            text = getString(
                if (designs.isEmpty()) R.string.configure_empty else R.string.configure_body,
            )
            setPadding(0, dpToPx(8f), 0, dpToPx(12f))
        })

        fun option(label: String, designId: String?) = Button(this).apply {
            text = if (designId == current) getString(R.string.configure_selected, label) else label
            isAllCaps = false
            setOnClickListener { choose(store, designId) }
        }
        designs.forEach { column.addView(option(it.name.ifBlank { kind.defaultDesign.name }, it.id)) }
        column.addView(option(getString(R.string.configure_default), null))
        column.addView(Button(this).apply {
            text = getString(R.string.configure_open_app)
            isAllCaps = false
            setOnClickListener {
                choose(store, current)
                startActivity(Intent(this@WidgetConfigureActivity, MainActivity::class.java))
            }
        })

        setContentView(ScrollView(this).apply {
            addView(column, ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
        })
    }

    private fun choose(store: WidgetDataStore, designId: String?) {
        store.assign(appWidgetId, designId)
        WidgetUpdateManager.updateInstance(this, appWidgetId)
        setResult(RESULT_OK, Intent().putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, appWidgetId))
        finish()
    }
}
