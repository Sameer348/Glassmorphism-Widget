package com.qurat.glassform.widgets

import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test

class WidgetSizingTest {
    @Test
    fun picksBucketsByShape() {
        assertEquals(WidgetSizing.Bucket.SMALL, WidgetSizing.from(110f, 110f, 3f).bucket)
        assertEquals(WidgetSizing.Bucket.MEDIUM, WidgetSizing.from(250f, 110f, 3f).bucket)
        assertEquals(WidgetSizing.Bucket.LARGE, WidgetSizing.from(300f, 300f, 3f).bucket)
    }

    @Test
    fun fitKeepsReferenceProportions() {
        val sizing = WidgetSizing.from(170f, 170f, 2f)
        assertEquals(1f, sizing.fit, 1e-6f)
        assertEquals(0.5f, WidgetSizing.from(85f, 200f, 2f).fit, 1e-6f)
    }

    @Test
    fun capsBitmapSize() {
        val (w, h) = WidgetSizing.from(400f, 400f, 4f).bitmapSize()
        assertTrue(w <= 720 && h <= 720)
        assertEquals(220 to 220, WidgetSizing.from(110f, 110f, 2f).bitmapSize())
    }

    @Test
    fun timePatternsFollowFormat() {
        assertEquals("h:mm a" to "HH:mm", WidgetText.timePatterns(ClockOptions()))
        assertEquals(
            "HH:mm:ss" to "HH:mm:ss",
            WidgetText.timePatterns(ClockOptions(timeFormat = TimeFormat.H24, showSeconds = true)),
        )
        assertEquals("h:mm a" to "h:mm a", WidgetText.timePatterns(ClockOptions(timeFormat = TimeFormat.H12)))
    }
}
