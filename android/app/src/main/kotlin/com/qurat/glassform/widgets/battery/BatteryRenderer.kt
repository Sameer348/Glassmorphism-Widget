package com.qurat.glassform.widgets.battery

import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.Path
import android.graphics.RectF
import com.qurat.glassform.services.BatteryStatus
import com.qurat.glassform.widgets.Alignment
import com.qurat.glassform.widgets.BatteryDisplay
import com.qurat.glassform.widgets.GlassRenderer
import com.qurat.glassform.widgets.LayoutStyle
import com.qurat.glassform.widgets.WidgetDesign
import com.qurat.glassform.widgets.WidgetSizing
import com.qurat.glassform.widgets.WidgetTypefaces
import kotlin.math.min

/** Draws battery content in reference units, mirroring the Flutter renderer. */
object BatteryRenderer {
    data class Labels(val charging: String, val onBattery: String)

    fun draw(
        canvas: Canvas,
        design: WidgetDesign,
        status: BatteryStatus,
        sizing: WidgetSizing,
        pxPerDp: Float,
        labels: Labels,
    ) {
        val unit = sizing.fit * pxPerDp // px per reference unit
        val padding = design.layout.padding * unit
        val area = RectF(padding, padding, canvas.width - padding, canvas.height - padding)
        val percent = "${(status.level * 100).toInt()}%"
        if (design.battery.display == BatteryDisplay.RING) {
            drawRing(canvas, design, status, area, unit, percent, sizing)
        } else {
            drawText(canvas, design, status, area, unit, percent, labels)
        }
    }

    private fun textPaint(design: WidgetDesign, color: Int, sizePx: Float) =
        Paint(Paint.ANTI_ALIAS_FLAG).apply {
            this.color = color
            textSize = sizePx
            typeface = WidgetTypefaces.typeface(design.typography)
        }

    /** Shrinks [paint] until [text] fits [maxWidth]. */
    private fun fit(paint: Paint, text: String, maxWidth: Float) {
        val width = paint.measureText(text)
        if (width > maxWidth && width > 0) paint.textSize *= maxWidth / width
    }

    private fun x(area: RectF, alignment: Alignment, width: Float) = when (alignment) {
        Alignment.START -> area.left
        Alignment.CENTER -> area.centerX() - width / 2
        Alignment.END -> area.right - width
    }

    private fun drawText(
        canvas: Canvas,
        design: WidgetDesign,
        status: BatteryStatus,
        area: RectF,
        unit: Float,
        percent: String,
        labels: Labels,
    ) {
        val scale = design.typography.scale
        val align = design.layout.alignment
        val colors = design.colors

        // Battery glyph at the top.
        val glyphW = 34 * unit
        val glyphH = 18 * unit
        drawGlyph(canvas, x(area, align, glyphW), area.top, glyphW, glyphH, unit, status, colors.accent)

        val label = if (design.battery.showChargingStatus) {
            if (status.isCharging) labels.charging else labels.onBattery
        } else {
            null
        }
        var bottom = area.bottom
        if (label != null) {
            val paint = textPaint(design, colors.secondaryText, 13 * scale * unit)
            fit(paint, label, area.width())
            canvas.drawText(label, x(area, align, paint.measureText(label)), bottom - paint.descent(), paint)
            bottom -= paint.textSize * 1.4f
        }
        if (design.layout.style == LayoutStyle.DETAILED) {
            val barH = 8 * unit
            val bar = RectF(area.left, bottom - barH, area.right, bottom)
            val track = Paint(Paint.ANTI_ALIAS_FLAG).apply {
                color = GlassRenderer.withAlpha(colors.text, 0.14f)
            }
            canvas.drawRoundRect(bar, barH, barH, track)
            val filled = RectF(bar.left, bar.top, bar.left + bar.width() * status.level, bar.bottom)
            canvas.drawRoundRect(filled, barH, barH, Paint(Paint.ANTI_ALIAS_FLAG).apply { color = colors.accent })
            bottom -= barH + 8 * unit
        }

        val big = textPaint(design, colors.text, 52 * scale * unit)
        fit(big, percent, area.width())
        val room = bottom - (area.top + glyphH)
        if (big.textSize > room * 0.9f) big.textSize = room * 0.9f
        val baseline = area.top + glyphH + (room + big.textSize * 0.7f) / 2
        canvas.drawText(percent, x(area, align, big.measureText(percent)), baseline, big)
    }

    private fun drawRing(
        canvas: Canvas,
        design: WidgetDesign,
        status: BatteryStatus,
        area: RectF,
        unit: Float,
        percent: String,
        sizing: WidgetSizing,
    ) {
        val diameter = min(
            (if (sizing.bucket == WidgetSizing.Bucket.SMALL) 124 else 150) * unit,
            min(area.width(), area.height()),
        )
        val stroke = 11 * unit
        val ring = RectF(
            area.centerX() - diameter / 2 + stroke / 2,
            area.centerY() - diameter / 2 + stroke / 2,
            area.centerX() + diameter / 2 - stroke / 2,
            area.centerY() + diameter / 2 - stroke / 2,
        )
        val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            style = Paint.Style.STROKE
            strokeWidth = stroke
            strokeCap = Paint.Cap.ROUND
            color = GlassRenderer.withAlpha(design.colors.text, 0.14f)
        }
        canvas.drawArc(ring, 0f, 360f, false, paint)
        paint.color = design.colors.accent
        canvas.drawArc(ring, -90f, 360f * status.level, false, paint)

        val text = textPaint(design, design.colors.text, 28 * design.typography.scale * unit)
        fit(text, percent, ring.width() * 0.7f)
        canvas.drawText(
            percent,
            ring.centerX() - text.measureText(percent) / 2,
            ring.centerY() + text.textSize * 0.35f,
            text,
        )
    }

    private fun drawGlyph(
        canvas: Canvas,
        left: Float,
        top: Float,
        width: Float,
        height: Float,
        unit: Float,
        status: BatteryStatus,
        color: Int,
    ) {
        val stroke = 2 * unit
        val body = RectF(left + stroke / 2, top + stroke / 2, left + width - 4 * unit, top + height - stroke / 2)
        val outline = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            style = Paint.Style.STROKE
            strokeWidth = stroke
            this.color = color
        }
        canvas.drawRoundRect(body, 4 * unit, 4 * unit, outline)
        val cap = RectF(body.right + unit, top + height * 0.3f, left + width, top + height * 0.7f)
        canvas.drawRoundRect(cap, unit, unit, Paint(outline).apply { style = Paint.Style.FILL })

        val inset = 3 * unit
        val fill = RectF(
            body.left + inset,
            body.top + inset,
            body.left + inset + (body.width() - inset * 2) * status.level,
            body.bottom - inset,
        )
        canvas.drawRoundRect(fill, 2 * unit, 2 * unit, Paint(outline).apply { style = Paint.Style.FILL })

        if (status.isCharging) {
            val bolt = Path().apply {
                val cx = body.centerX()
                val cy = body.centerY()
                moveTo(cx + 1 * unit, cy - 7 * unit)
                lineTo(cx - 4 * unit, cy + 1 * unit)
                lineTo(cx, cy + 1 * unit)
                lineTo(cx - 1 * unit, cy + 7 * unit)
                lineTo(cx + 4 * unit, cy - 1 * unit)
                lineTo(cx, cy - 1 * unit)
                close()
            }
            val boltPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply { this.color = 0xFFFFFFFF.toInt() }
            canvas.drawPath(bolt, boltPaint)
        }
    }
}
