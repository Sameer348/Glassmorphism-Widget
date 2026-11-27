package com.qurat.glassform.widgets.photo

import android.content.Context
import android.graphics.Bitmap
import android.graphics.BitmapShader
import android.graphics.Canvas
import android.graphics.LinearGradient
import android.graphics.Matrix
import android.graphics.Paint
import android.graphics.RectF
import android.graphics.Shader
import android.widget.RemoteViews
import com.qurat.glassform.R
import com.qurat.glassform.services.PhotoStore
import com.qurat.glassform.widgets.Alignment
import com.qurat.glassform.widgets.BaseGlassWidget
import com.qurat.glassform.widgets.CanvasText
import com.qurat.glassform.widgets.GlassRenderer
import com.qurat.glassform.widgets.WidgetDesign
import com.qurat.glassform.widgets.WidgetKind
import com.qurat.glassform.widgets.WidgetSizing

/**
 * One photo or a 2x2 collage of photos the user picked in the app. Photos are
 * read from app-private storage; no photo-library access is involved. Updated
 * only when designs change (no periodic refresh).
 */
class PhotoWidget : BaseGlassWidget() {
    override val kind = WidgetKind.PHOTO

    override fun buildViews(context: Context, design: WidgetDesign, sizing: WidgetSizing): RemoteViews {
        val bitmap = GlassRenderer.background(context, design, sizing)
        val canvas = Canvas(bitmap)
        val unit = sizing.fit * GlassRenderer.pxPerDp(sizing, bitmap.width)
        val pad = design.layout.padding * unit
        val area = RectF(pad, pad, bitmap.width - pad, bitmap.height - pad)
        val count = design.photo.photoCount.coerceIn(1, 4).let { if (it > 1) 4 else 1 }
        val gap = 6 * unit
        val tiles = if (count == 1) {
            listOf(area)
        } else {
            val w = (area.width() - gap) / 2
            val h = (area.height() - gap) / 2
            (0 until 4).map { i ->
                val left = area.left + (i % 2) * (w + gap)
                val top = area.top + (i / 2) * (h + gap)
                RectF(left, top, left + w, top + h)
            }
        }
        tiles.forEachIndexed { index, tile ->
            val name = design.photo.photos.getOrNull(index)
            val photo = name?.let { PhotoStore.load(context, it, tile.width().coerceAtLeast(tile.height()).toInt()) }
            drawTile(canvas, tile, 14 * unit, photo, index)
            photo?.recycle()
        }
        if (design.photo.photos.isEmpty()) {
            val text = CanvasText(design, unit)
            val p = text.paint(design.colors.text, 13f)
            text.line(canvas, context.getString(R.string.photo_choose), p, area, area.bottom - p.descent() - 6 * unit, Alignment.CENTER)
        }
        return RemoteViews(context.packageName, R.layout.widget_battery).apply {
            setImageViewBitmap(R.id.widget_background, bitmap)
            setContentDescription(R.id.widget_root, context.getString(R.string.widget_label_photo))
        }
    }

    private fun drawTile(canvas: Canvas, rect: RectF, radius: Float, photo: Bitmap?, index: Int) {
        val paint = Paint(Paint.ANTI_ALIAS_FLAG or Paint.FILTER_BITMAP_FLAG)
        if (photo != null) {
            // Centre-crop the photo into the tile.
            val scale = maxOf(rect.width() / photo.width, rect.height() / photo.height)
            val matrix = Matrix().apply {
                setScale(scale, scale)
                postTranslate(
                    rect.left + (rect.width() - photo.width * scale) / 2,
                    rect.top + (rect.height() - photo.height * scale) / 2,
                )
            }
            paint.shader = BitmapShader(photo, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP).apply {
                setLocalMatrix(matrix)
            }
        } else {
            val (a, b) = PLACEHOLDERS[index % PLACEHOLDERS.size]
            paint.shader = LinearGradient(rect.left, rect.top, rect.right, rect.bottom, a, b, Shader.TileMode.CLAMP)
        }
        canvas.drawRoundRect(rect, radius, radius, paint)
    }

    private companion object {
        /** Same original placeholder gradients as the Flutter preview. */
        val PLACEHOLDERS = listOf(
            0xFFFFB38A.toInt() to 0xFF8B6CFF.toInt(),
            0xFF38C6F4.toInt() to 0xFF3CCB8F.toInt(),
            0xFFFF6FAE.toInt() to 0xFFFFD166.toInt(),
            0xFF4F8DFF.toInt() to 0xFF1C1F26.toInt(),
        )
    }
}
