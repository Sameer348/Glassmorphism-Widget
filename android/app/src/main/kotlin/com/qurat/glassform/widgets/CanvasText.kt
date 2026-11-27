package com.qurat.glassform.widgets

import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.RectF

/** Small helpers shared by bitmap-drawn widgets. */
class CanvasText(private val design: WidgetDesign, private val unit: Float) {
    fun paint(color: Int, size: Float, weight: FontWeight? = null): Paint =
        Paint(Paint.ANTI_ALIAS_FLAG).apply {
            this.color = color
            textSize = size * design.typography.scale * unit
            typeface = WidgetTypefaces.typeface(
                if (weight == null) design.typography else design.typography.copy(weight = weight),
            )
        }

    /** Shrinks [paint] so [text] fits [maxWidth]. */
    fun fit(paint: Paint, text: String, maxWidth: Float) {
        val width = paint.measureText(text)
        if (width > maxWidth && width > 0) paint.textSize *= maxWidth / width
    }

    fun x(area: RectF, width: Float, alignment: Alignment = design.layout.alignment) = when (alignment) {
        Alignment.START -> area.left
        Alignment.CENTER -> area.centerX() - width / 2
        Alignment.END -> area.right - width
    }

    /** Draws one fitted line in [area] at [baseline]; returns the paint used. */
    fun line(canvas: Canvas, text: String, paint: Paint, area: RectF, baseline: Float, alignment: Alignment = design.layout.alignment): Paint {
        fit(paint, text, area.width())
        canvas.drawText(text, x(area, paint.measureText(text), alignment), baseline, paint)
        return paint
    }

    /** Text with an ellipsis if it can't fit [maxWidth] at the current size. */
    fun ellipsize(text: String, paint: Paint, maxWidth: Float): String {
        if (paint.measureText(text) <= maxWidth) return text
        var end = text.length
        while (end > 1 && paint.measureText(text.substring(0, end) + "…") > maxWidth) end--
        return text.substring(0, end) + "…"
    }
}
