package com.qurat.glassform.widgets.battery

import android.content.Context
import com.qurat.glassform.widgets.DirectionalCanvas
import android.widget.RemoteViews
import com.qurat.glassform.R
import com.qurat.glassform.services.BatteryService
import com.qurat.glassform.widgets.BaseGlassWidget
import com.qurat.glassform.widgets.GlassRenderer
import com.qurat.glassform.widgets.WidgetDesign
import com.qurat.glassform.widgets.WidgetKind
import com.qurat.glassform.widgets.WidgetSizing

/**
 * Battery level and charging state, drawn as one bitmap. Refreshed by the
 * system every 30 minutes (`updatePeriodMillis`) and whenever the app syncs
 * designs; there is no continuous monitoring.
 */
class BatteryWidget : BaseGlassWidget() {
    override val kind = WidgetKind.BATTERY

    override fun buildViews(context: Context, design: WidgetDesign, sizing: WidgetSizing): RemoteViews {
        val status = BatteryService.read(context)
        val bitmap = GlassRenderer.background(context, design, sizing)
        val labels = BatteryRenderer.Labels(
            charging = context.getString(R.string.battery_charging),
            onBattery = context.getString(R.string.battery_on_battery),
        )
        BatteryRenderer.draw(
            DirectionalCanvas.create(context, bitmap),
            design,
            status,
            sizing,
            GlassRenderer.pxPerDp(sizing, bitmap.width),
            labels,
        )
        return RemoteViews(context.packageName, R.layout.widget_battery).apply {
            setImageViewBitmap(R.id.widget_background, bitmap)
            setContentDescription(
                R.id.widget_root,
                context.getString(R.string.battery_description, (status.level * 100).toInt()) + ", " +
                    context.getString(if (status.isCharging) R.string.battery_charging else R.string.battery_on_battery),
            )
        }
    }
}
