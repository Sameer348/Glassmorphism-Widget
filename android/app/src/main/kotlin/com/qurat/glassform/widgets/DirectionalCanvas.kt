package com.qurat.glassform.widgets

import android.content.Context
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Paint
import android.view.View

/**
 * A bitmap canvas that mirrors layout for right-to-left languages.
 *
 * Renderers lay widgets out left-to-right. In RTL the whole canvas is
 * mirrored, so "start" alignment, forecast order, month grids and agenda
 * bars all flip, while each text run is flipped back around its own centre
 * so it stays readable. Text must use the default `Paint.Align.LEFT`.
 * Don't use it for bitmaps that contain photos.
 */
class DirectionalCanvas(bitmap: Bitmap, private val rtl: Boolean) : Canvas(bitmap) {
    init {
        if (rtl) scale(-1f, 1f, bitmap.width / 2f, 0f)
    }

    override fun drawText(text: String, x: Float, y: Float, paint: Paint) {
        if (!rtl) return super.drawText(text, x, y, paint)
        val width = paint.measureText(text)
        save()
        scale(-1f, 1f, x + width / 2f, y)
        super.drawText(text, x, y, paint)
        restore()
    }

    companion object {
        fun isRtl(context: Context): Boolean =
            context.resources.configuration.layoutDirection == View.LAYOUT_DIRECTION_RTL

        fun create(context: Context, bitmap: Bitmap) = DirectionalCanvas(bitmap, isRtl(context))
    }
}
