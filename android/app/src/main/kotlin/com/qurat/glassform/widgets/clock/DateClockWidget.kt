package com.qurat.glassform.widgets.clock

import android.content.Context
import android.view.Gravity
import android.view.View
import android.widget.RemoteViews
import com.qurat.glassform.R
import com.qurat.glassform.widgets.Alignment
import com.qurat.glassform.widgets.BaseGlassWidget
import com.qurat.glassform.widgets.FontWeight
import com.qurat.glassform.widgets.GlassRenderer
import com.qurat.glassform.widgets.Typography
import com.qurat.glassform.widgets.WidgetDesign
import com.qurat.glassform.widgets.WidgetKind
import com.qurat.glassform.widgets.WidgetSizing
import com.qurat.glassform.widgets.WidgetText
import com.qurat.glassform.widgets.dpToPx

/** Weekday, day and month stacked with the time; all self-updating. */
class DateClockWidget : BaseGlassWidget() {
    override val kind = WidgetKind.DATE_CLOCK

    override fun buildViews(context: Context, design: WidgetDesign, sizing: WidgetSizing): RemoteViews {
        val views = RemoteViews(context.packageName, R.layout.widget_date_clock)
        views.setImageViewBitmap(R.id.widget_background, GlassRenderer.background(context, design, sizing))
        views.removeAllViews(R.id.date_column)
        views.removeAllViews(R.id.time_column)

        val fit = sizing.fit
        val scale = design.typography.scale * fit
        val padding = design.layout.padding * fit
        val pad = context.dpToPx(padding)
        views.setViewPadding(R.id.widget_content, pad, pad, pad, pad)

        val wide = sizing.isWide
        val columnWidth = (sizing.widthDp - padding * 2) / if (wide) 2 else 1
        val align = design.layout.alignment
        val gravity = WidgetText.horizontalGravity(align) or Gravity.CENTER_VERTICAL
        views.setInt(R.id.date_column, "setGravity", gravity)
        views.setInt(R.id.time_column, "setGravity", Gravity.CENTER)

        fun clock(pattern: String, typography: Typography, color: Int, size: Float) =
            WidgetText.textClock(context, typography, pattern, pattern, color, size * scale, columnWidth, align)

        val base = design.typography
        views.addView(R.id.date_column, clock("EEE", base.copy(weight = FontWeight.BOLD), design.colors.accent, 13f))
        views.addView(R.id.date_column, clock("d", base.copy(weight = FontWeight.LIGHT), design.colors.text, if (wide) 72f else 56f))
        views.addView(R.id.date_column, clock("MMMM", base, design.colors.secondaryText, 14f))

        val (time12, time24) = WidgetText.timePatterns(design.clock)
        val time = WidgetText.textClock(
            context, base, time12, time24, design.colors.text,
            (if (wide) 44f else 22f) * scale, columnWidth, if (wide) Alignment.CENTER else align,
        )
        if (wide) {
            views.setViewVisibility(R.id.time_column, View.VISIBLE)
            views.addView(R.id.time_column, time)
        } else {
            views.setViewVisibility(R.id.time_column, View.GONE)
            views.addView(R.id.date_column, time)
        }
        return views
    }
}
