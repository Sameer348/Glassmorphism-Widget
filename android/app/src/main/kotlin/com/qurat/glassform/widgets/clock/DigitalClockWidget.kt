package com.qurat.glassform.widgets.clock

import android.content.Context
import android.view.Gravity
import android.widget.RemoteViews
import com.qurat.glassform.R
import com.qurat.glassform.widgets.BaseGlassWidget
import com.qurat.glassform.widgets.GlassRenderer
import com.qurat.glassform.widgets.LayoutStyle
import com.qurat.glassform.widgets.WidgetDesign
import com.qurat.glassform.widgets.WidgetKind
import com.qurat.glassform.widgets.WidgetSizing
import com.qurat.glassform.widgets.WidgetText
import com.qurat.glassform.widgets.dpToPx

/**
 * Digital time with an optional date line. Uses TextClock, so the system
 * keeps it current with no scheduled updates or wakeups.
 */
class DigitalClockWidget : BaseGlassWidget() {
    override val kind = WidgetKind.DIGITAL_CLOCK

    override fun buildViews(context: Context, design: WidgetDesign, sizing: WidgetSizing): RemoteViews {
        val views = RemoteViews(context.packageName, R.layout.widget_clock)
        views.setImageViewBitmap(R.id.widget_background, GlassRenderer.background(context, design, sizing))
        views.removeAllViews(R.id.widget_content)

        val fit = sizing.fit
        val scale = design.typography.scale
        val padding = design.layout.padding * fit
        val contentWidth = sizing.widthDp - padding * 2
        val pad = context.dpToPx(padding)
        views.setViewPadding(R.id.widget_content, pad, pad, pad, pad)
        views.setInt(
            R.id.widget_content,
            "setGravity",
            WidgetText.horizontalGravity(design.layout.alignment) or Gravity.CENTER_VERTICAL,
        )

        val (time12, time24) = WidgetText.timePatterns(design.clock)
        val timeSize = when (sizing.bucket) {
            WidgetSizing.Bucket.SMALL -> 46f
            WidgetSizing.Bucket.MEDIUM -> 64f
            WidgetSizing.Bucket.LARGE -> 96f
        }
        views.addView(
            R.id.widget_content,
            WidgetText.textClock(
                context, design.typography, time12, time24, design.colors.text,
                timeSize * scale * fit, contentWidth, design.layout.alignment,
            ),
        )

        val elegant = design.type == "clock"
        if (design.clock.showDate && design.layout.style != LayoutStyle.COMPACT) {
            val date = WidgetText.localizedPattern(if (elegant) "dMMMMy" else "EEEEdMMMM")
            views.addView(
                R.id.widget_content,
                WidgetText.textClock(
                    context, design.typography, date, date, design.colors.secondaryText,
                    15f * scale * fit, contentWidth, design.layout.alignment,
                ),
            )
        }
        return views
    }
}
