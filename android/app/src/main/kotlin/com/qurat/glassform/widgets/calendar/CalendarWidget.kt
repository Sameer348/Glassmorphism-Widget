package com.qurat.glassform.widgets.calendar

import android.content.Context
import com.qurat.glassform.widgets.DirectionalCanvas
import android.widget.RemoteViews
import com.qurat.glassform.R
import com.qurat.glassform.services.CalendarService
import com.qurat.glassform.widgets.BaseGlassWidget
import com.qurat.glassform.widgets.CalendarView
import com.qurat.glassform.widgets.GlassRenderer
import com.qurat.glassform.widgets.LayoutStyle
import com.qurat.glassform.widgets.WidgetDesign
import com.qurat.glassform.widgets.WidgetKind
import com.qurat.glassform.widgets.WidgetSizing

/**
 * Today, Month or Agenda. Event views read the device calendar only when
 * the user granted access from the editor. Refreshed every 30 minutes and on
 * every design sync, so the date can lag up to 30 minutes past midnight.
 */
class CalendarWidget : BaseGlassWidget() {
    override val kind = WidgetKind.CALENDAR

    override fun buildViews(context: Context, design: WidgetDesign, sizing: WidgetSizing): RemoteViews {
        val wantsEvents = design.calendar.view == CalendarView.AGENDA ||
            (design.layout.style == LayoutStyle.DETAILED && sizing.isWide)
        val hasAccess = CalendarService.hasAccess(context)
        val events = if (wantsEvents && hasAccess) {
            CalendarService.upcoming(context, design.calendar.maxEvents + 2)
        } else {
            emptyList()
        }
        val bitmap = GlassRenderer.background(context, design, sizing)
        CalendarRenderer.draw(
            DirectionalCanvas.create(context, bitmap), context, design, sizing,
            GlassRenderer.pxPerDp(sizing, bitmap.width),
            events, hasAccess,
        )
        return RemoteViews(context.packageName, R.layout.widget_battery).apply {
            setImageViewBitmap(R.id.widget_background, bitmap)
            setContentDescription(
                R.id.widget_root,
                CalendarRenderer.describe(context, design, wantsEvents, events, hasAccess),
            )
        }
    }
}
