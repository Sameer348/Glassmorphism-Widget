package com.qurat.glassform.widgets

import android.graphics.Color
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test

/** The home-screen glass must stay readable on any wallpaper. */
class FrostTest {
    @Test
    fun lightTextGetsADarkScrimAndDarkTextALightOne() {
        assertEquals(Color.BLACK, Frost.of(GlassStyle(), Color.WHITE).scrimColor)
        assertEquals(Color.WHITE, Frost.of(GlassStyle(), 0xFF1C1F26.toInt()).scrimColor)
    }

    @Test
    fun fillIsStrongerThanTheAppPreviewButNeverOpaque() {
        for (opacity in listOf(0f, 0.16f, 0.5f, 1f)) {
            val frost = Frost.of(GlassStyle(opacity = opacity), Color.WHITE)
            // The app preview uses opacity x1.35 / x0.65 over a blurred backdrop.
            assertTrue(frost.tintStart >= minOf(opacity * 1.35f, 0.9f))
            assertTrue(frost.tintStart <= 0.9f && frost.tintEnd <= 0.8f)
        }
    }

    @Test
    fun wallpaperColorTintsTheScrimLikeABlurWould() {
        val teal = 0xFF2AA198.toInt()
        val frost = Frost.of(GlassStyle(), Color.WHITE, teal)
        // Darkened teal, not plain black: the glass picks up the wallpaper.
        assertTrue(frost.scrimColor != Color.BLACK)
        assertTrue(Frost.luminance(frost.scrimColor) < Frost.luminance(teal))
        // Without a known wallpaper color it falls back to black.
        assertEquals(Color.BLACK, Frost.of(GlassStyle(), Color.WHITE).scrimColor)
    }

    @Test
    fun mixBlendsChannels() {
        assertEquals(0xFF808080.toInt(), Frost.mix(Color.BLACK, Color.WHITE, 0.5f))
        assertEquals(Color.BLACK, Frost.mix(Color.BLACK, Color.WHITE, 0f))
        assertEquals(Color.WHITE, Frost.mix(Color.BLACK, Color.WHITE, 1f))
    }

    @Test
    fun faintBordersStayVisible() {
        assertEquals(0.28f, Frost.of(GlassStyle(), Color.WHITE).borderAlpha(0.05f), 0f)
        assertEquals(0.6f, Frost.of(GlassStyle(), Color.WHITE).borderAlpha(0.6f), 0f)
    }

    @Test
    fun luminanceMatchesWcag() {
        assertEquals(1.0, Frost.luminance(Color.WHITE), 1e-6)
        assertEquals(0.0, Frost.luminance(Color.BLACK), 1e-6)
        assertTrue(Frost.luminance(0xFF38C6F4.toInt()) > 0.45) // sky blue reads as light
    }
}
