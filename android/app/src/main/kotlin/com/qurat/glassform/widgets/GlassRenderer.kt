package com.qurat.glassform.widgets

import android.app.WallpaperManager
import android.content.Context
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.LinearGradient
import android.graphics.Paint
import android.graphics.RectF
import android.graphics.Shader
import android.os.Build
import kotlin.math.roundToInt

/**
 * Draws a widget's glass surface into a bitmap.
 *
 * Launchers can't blur the wallpaper behind a widget, so a plain translucent
 * tint (what the app's preview uses over its own blurred backdrop) looks
 * washed out on a real home screen and leaves text hard to read. This draws a
 * "frosted" stand-in instead, in layers:
 * 1. a readability scrim: dark under light text, light under dark text, so
 *    the design stays legible on any wallpaper;
 * 2. the design's tint/gradient, stronger than in the app preview;
 * 3. a soft white sheen from the top-left, like light on glass;
 * 4. the border, plus a brighter highlight along the top edge.
 * Shadows are left to the launcher.
 */
object GlassRenderer {
    fun background(context: Context, design: WidgetDesign, sizing: WidgetSizing): Bitmap {
        val (width, height) = sizing.bitmapSize()
        val bitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888)
        drawGlass(
            Canvas(bitmap), design.glass, design.colors.text, wallpaperColor(context),
            width.toFloat(), height.toFloat(), pxPerDp(sizing, width),
        )
        return bitmap
    }

    /**
     * The wallpaper's main color, if the system reports one. Needs no
     * permission and never exposes the image itself; used so the glass looks
     * like a blurred view of what's behind it.
     */
    fun wallpaperColor(context: Context): Int? {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O_MR1) return null
        return try {
            WallpaperManager.getInstance(context)
                .getWallpaperColors(WallpaperManager.FLAG_SYSTEM)
                ?.primaryColor
                ?.toArgb()
        } catch (_: Exception) {
            null
        }
    }

    /** Pixels per dp inside a bitmap produced by [background]. */
    fun pxPerDp(sizing: WidgetSizing, bitmapWidth: Int): Float = bitmapWidth / sizing.widthDp

    fun drawGlass(
        canvas: Canvas,
        glass: GlassStyle,
        textColor: Int,
        wallpaperColor: Int?,
        width: Float,
        height: Float,
        pxPerDp: Float,
    ) {
        val radius = glass.cornerRadius * pxPerDp
        val border = if (glass.borderEnabled) glass.borderWidth * pxPerDp else 0f
        val rect = RectF(border / 2, border / 2, width - border / 2, height - border / 2)
        val frost = Frost.of(glass, textColor, wallpaperColor)

        // 1. Readability scrim.
        canvas.drawRoundRect(rect, radius, radius, Paint(Paint.ANTI_ALIAS_FLAG).apply {
            color = withAlpha(frost.scrimColor, frost.scrimAlpha)
        })
        // 2. Tint / gradient.
        canvas.drawRoundRect(rect, radius, radius, Paint(Paint.ANTI_ALIAS_FLAG).apply {
            shader = LinearGradient(
                0f, 0f, width, height,
                withAlpha(glass.tint, frost.tintStart),
                withAlpha(if (glass.gradientEnabled) glass.gradientColor else glass.tint, frost.tintEnd),
                Shader.TileMode.CLAMP,
            )
        })
        // 3. Sheen from the top-left.
        canvas.drawRoundRect(rect, radius, radius, Paint(Paint.ANTI_ALIAS_FLAG).apply {
            shader = LinearGradient(
                0f, 0f, width * 0.6f, height * 0.6f,
                withAlpha(Color.WHITE, frost.sheen), withAlpha(Color.WHITE, 0f),
                Shader.TileMode.CLAMP,
            )
        })
        // 4. Border, with a brighter top edge.
        if (border > 0f) {
            canvas.drawRoundRect(rect, radius, radius, Paint(Paint.ANTI_ALIAS_FLAG).apply {
                style = Paint.Style.STROKE
                strokeWidth = border
                color = withAlpha(Color.WHITE, frost.borderAlpha(glass.borderOpacity))
            })
            canvas.drawRoundRect(rect, radius, radius, Paint(Paint.ANTI_ALIAS_FLAG).apply {
                style = Paint.Style.STROKE
                strokeWidth = border * 1.4f
                shader = LinearGradient(
                    0f, 0f, 0f, height * 0.35f,
                    withAlpha(Color.WHITE, frost.highlight), withAlpha(Color.WHITE, 0f),
                    Shader.TileMode.CLAMP,
                )
            })
        }
    }

    fun withAlpha(color: Int, alpha: Float): Int {
        val a = (alpha.coerceIn(0f, 1f) * 255).roundToInt()
        return (a shl 24) or (color and 0x00FFFFFF)
    }
}

/**
 * Layer strengths for the frosted home-screen look. Pure math, so it can be
 * unit-tested off-device.
 */
data class Frost(
    val scrimColor: Int,
    val scrimAlpha: Float,
    val tintStart: Float,
    val tintEnd: Float,
    val sheen: Float,
    val highlight: Float,
) {
    /** The edge stays visible even for designs with a faint border. */
    fun borderAlpha(designOpacity: Float): Float = maxOf(designOpacity, 0.28f)

    companion object {
        /**
         * [wallpaperColor] (if known) colors the scrim, the way a real blur
         * would show a soft, averaged version of the wallpaper: darkened
         * under light text, lightened under dark text.
         */
        fun of(glass: GlassStyle, textColor: Int, wallpaperColor: Int? = null): Frost {
            val lightText = luminance(textColor) > 0.45
            val base = if (lightText) Color.BLACK else Color.WHITE
            return Frost(
                scrimColor = if (wallpaperColor == null) base else mix(base, wallpaperColor, if (lightText) 0.38f else 0.30f),
                scrimAlpha = if (lightText) 0.50f else 0.55f,
                // Same strength as the app preview's glass, slightly lifted.
                tintStart = (glass.opacity * 1.35f + 0.04f).coerceIn(0f, 0.9f),
                tintEnd = (glass.opacity * 0.65f + 0.02f).coerceIn(0f, 0.8f),
                sheen = 0.16f,
                highlight = 0.50f,
            )
        }

        /** Linear mix of two opaque colors: 0 = [a], 1 = [b]. */
        fun mix(a: Int, b: Int, t: Float): Int {
            fun ch(shift: Int): Int {
                val x = (a shr shift) and 0xFF
                val y = (b shr shift) and 0xFF
                return (x + (y - x) * t).roundToInt().coerceIn(0, 255)
            }
            return (0xFF shl 24) or (ch(16) shl 16) or (ch(8) shl 8) or ch(0)
        }

        /** WCAG relative luminance of an ARGB color (alpha ignored). */
        fun luminance(argb: Int): Double {
            fun channel(shift: Int): Double {
                val c = ((argb shr shift) and 0xFF) / 255.0
                return if (c <= 0.03928) c / 12.92 else Math.pow((c + 0.055) / 1.055, 2.4)
            }
            return 0.2126 * channel(16) + 0.7152 * channel(8) + 0.0722 * channel(0)
        }
    }
}
