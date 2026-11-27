package com.qurat.glassform.widgets.calendar

import android.content.Context
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.RectF
import android.text.format.DateFormat
import com.qurat.glassform.R
import com.qurat.glassform.services.CalendarEvent
import com.qurat.glassform.widgets.Alignment
import com.qurat.glassform.widgets.CalendarView
import com.qurat.glassform.widgets.CanvasText
import com.qurat.glassform.widgets.FontWeight
import com.qurat.glassform.widgets.LayoutStyle
import com.qurat.glassform.widgets.WidgetDesign
import com.qurat.glassform.widgets.WidgetSizing
import java.time.DayOfWeek
import java.time.Instant
import java.time.LocalDate
import java.time.YearMonth
import java.time.ZoneId
import java.time.format.TextStyle
import java.util.Date
import java.util.Locale

/** Draws calendar views in reference units, mirroring Flutter's `CalendarContent`. */
object CalendarRenderer {
    fun draw(
        canvas: Canvas,
        context: Context,
        design: WidgetDesign,
        sizing: WidgetSizing,
        pxPerDp: Float,
        events: List<CalendarEvent>,
        hasAccess: Boolean,
        today: LocalDate = LocalDate.now(),
    ) {
        val unit = sizing.fit * pxPerDp
        val pad = design.layout.padding * unit
        val area = RectF(pad, pad, canvas.width - pad, canvas.height - pad)
        val text = CanvasText(design, unit)

        if (design.layout.style == LayoutStyle.DETAILED && sizing.isWide) {
            val split = area.left + area.width() * 0.4f
            drawToday(canvas, design, text, RectF(area.left, area.top, split, area.bottom), today)
            drawAgenda(canvas, context, design, text, RectF(split + 16 * unit, area.top, area.right, area.bottom), unit, events, hasAccess, header = false)
            return
        }
        when (design.calendar.view) {
            CalendarView.TODAY -> drawToday(canvas, design, text, area, today)
            CalendarView.MONTH -> drawMonth(canvas, design, text, area, unit, today)
            CalendarView.AGENDA -> drawAgenda(canvas, context, design, text, area, unit, events, hasAccess, header = true)
        }
    }

    private fun drawToday(canvas: Canvas, design: WidgetDesign, text: CanvasText, area: RectF, today: LocalDate) {
        val locale = Locale.getDefault()
        val weekday = text.paint(design.colors.accent, 13f, FontWeight.BOLD)
        val day = text.paint(design.colors.text, 76f, FontWeight.LIGHT)
        val month = text.paint(design.colors.secondaryText, 14f)
        // Shrink the big number if the area is short.
        val total = weekday.textSize + day.textSize + month.textSize * 1.4f
        if (total > area.height()) listOf(weekday, day, month).forEach { it.textSize *= area.height() / total }
        var y = area.centerY() - (weekday.textSize + day.textSize * 0.8f + month.textSize) / 2 + weekday.textSize
        text.line(canvas, today.dayOfWeek.getDisplayName(TextStyle.FULL, locale).uppercase(locale), weekday, area, y)
        y += day.textSize * 0.85f
        text.line(canvas, today.dayOfMonth.toString(), day, area, y)
        y += month.textSize * 1.4f
        val monthYear = "${today.month.getDisplayName(TextStyle.FULL, locale)} ${today.year}"
        text.line(canvas, monthYear, month, area, y)
    }

    private fun drawMonth(canvas: Canvas, design: WidgetDesign, text: CanvasText, area: RectF, unit: Float, today: LocalDate) {
        val locale = Locale.getDefault()
        val title = text.paint(design.colors.accent, 15f, FontWeight.BOLD)
        text.line(canvas, today.month.getDisplayName(TextStyle.FULL, locale), title, area, area.top + title.textSize, Alignment.START)

        val first = if (design.calendar.weekStartsMonday) DayOfWeek.MONDAY else DayOfWeek.SUNDAY
        val month = YearMonth.from(today)
        val leading = (month.atDay(1).dayOfWeek.value - first.value + 7) % 7
        val cells = leading + month.lengthOfMonth()
        val rows = (cells + 6) / 7 + 1 // + header row
        val grid = RectF(area.left, area.top + title.textSize * 1.6f, area.right, area.bottom)
        val cellW = grid.width() / 7
        val cellH = grid.height() / rows

        val header = text.paint(design.colors.secondaryText, 10f, FontWeight.BOLD)
        val number = text.paint(design.colors.text, 12f)
        val size = minOf(cellH * 0.6f, cellW * 0.55f)
        header.textSize = minOf(header.textSize, size * 0.85f)
        number.textSize = minOf(number.textSize, size)
        val highlight = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = design.colors.accent }

        for (i in 0 until 7) {
            val label = first.plus(i.toLong()).getDisplayName(TextStyle.NARROW, locale)
            val cx = grid.left + cellW * (i + 0.5f)
            canvas.drawText(label, cx - header.measureText(label) / 2, grid.top + cellH * 0.5f + header.textSize * 0.35f, header)
        }
        for (day in 1..month.lengthOfMonth()) {
            val index = leading + day - 1
            val cx = grid.left + cellW * (index % 7 + 0.5f)
            val cy = grid.top + cellH * (index / 7 + 1.5f)
            val label = day.toString()
            if (day == today.dayOfMonth) canvas.drawCircle(cx, cy, minOf(cellW, cellH) * 0.42f, highlight)
            number.isFakeBoldText = day == today.dayOfMonth
            canvas.drawText(label, cx - number.measureText(label) / 2, cy + number.textSize * 0.35f, number)
        }
    }

    private fun drawAgenda(
        canvas: Canvas,
        context: Context,
        design: WidgetDesign,
        text: CanvasText,
        area: RectF,
        unit: Float,
        events: List<CalendarEvent>,
        hasAccess: Boolean,
        header: Boolean,
    ) {
        var top = area.top
        if (header) {
            val p = text.paint(design.colors.accent, 13f, FontWeight.BOLD)
            text.line(canvas, context.getString(R.string.calendar_up_next), p, area, top + p.textSize, Alignment.START)
            top += p.textSize * 1.8f
        }
        val message = when {
            !hasAccess -> context.getString(R.string.calendar_allow_access)
            events.isEmpty() -> context.getString(R.string.calendar_no_events)
            else -> null
        }
        if (message != null) {
            val p = text.paint(design.colors.secondaryText, 13f)
            text.line(canvas, message, p, area, (top + area.bottom) / 2, Alignment.START)
            return
        }

        val titleP = text.paint(design.colors.text, 14f, FontWeight.MEDIUM)
        val timeP = text.paint(design.colors.secondaryText, 12f)
        val rowH = (titleP.textSize + timeP.textSize) * 1.25f + 8 * unit
        val fits = ((area.bottom - top) / rowH).toInt().coerceAtLeast(0)
        val bar = Paint(Paint.ANTI_ALIAS_FLAG)
        val textLeft = area.left + 13 * unit
        events.take(minOf(fits, design.calendar.maxEvents)).forEach { event ->
            bar.color = event.color?.let { it or 0xFF000000.toInt() } ?: design.colors.accent
            canvas.drawRoundRect(RectF(area.left, top + 4 * unit, area.left + 3 * unit, top + rowH - 6 * unit), 2 * unit, 2 * unit, bar)
            val title = text.ellipsize(event.title, titleP, area.right - textLeft)
            canvas.drawText(title, textLeft, top + titleP.textSize + 2 * unit, titleP)
            canvas.drawText(whenLabel(context, event), textLeft, top + titleP.textSize * 1.2f + timeP.textSize + 4 * unit, timeP)
            top += rowH
        }
    }

    /**
     * What TalkBack reads for the widget: the full date, then, for event
     * views, the next events (or why there are none). Mirrors what's drawn.
     */
    fun describe(
        context: Context,
        design: WidgetDesign,
        wantsEvents: Boolean,
        events: List<CalendarEvent>,
        hasAccess: Boolean,
        today: LocalDate = LocalDate.now(),
    ): String {
        val date = today.format(
            java.time.format.DateTimeFormatter.ofLocalizedDate(java.time.format.FormatStyle.FULL)
                .withLocale(Locale.getDefault()),
        )
        if (!wantsEvents) return date
        val detail = when {
            !hasAccess -> context.getString(R.string.calendar_allow_access)
            events.isEmpty() -> context.getString(R.string.calendar_no_events)
            else -> context.getString(R.string.calendar_up_next) + ": " +
                events.take(design.calendar.maxEvents)
                    .joinToString("; ") { "${it.title}, ${whenLabel(context, it)}" }
        }
        return "$date. $detail"
    }

    /** "09:30", "Tomorrow 09:30", "All day", "Fri 14:00". */
    fun whenLabel(context: Context, event: CalendarEvent, zone: ZoneId = ZoneId.systemDefault()): String {
        val today = LocalDate.now(zone)
        val day = Instant.ofEpochMilli(event.begin).atZone(if (event.allDay) ZoneId.of("UTC") else zone).toLocalDate()
        val prefix = when {
            !day.isAfter(today) -> ""
            day == today.plusDays(1) -> context.getString(R.string.calendar_tomorrow) + " "
            else -> day.dayOfWeek.getDisplayName(TextStyle.SHORT, Locale.getDefault()) + " "
        }
        if (event.allDay) return (prefix + context.getString(R.string.calendar_all_day)).trim()
        return prefix + DateFormat.getTimeFormat(context).format(Date(event.begin))
    }
}
