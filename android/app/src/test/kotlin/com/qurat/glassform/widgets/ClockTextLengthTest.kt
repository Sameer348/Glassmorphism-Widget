package com.qurat.glassform.widgets

import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test
import java.util.Locale

class ClockTextLengthTest {
    @Test
    fun countsTheRenderedDayPeriodAndTwoDigitHours() {
        // "12:58 PM" is 8 characters, though the pattern has 6.
        assertEquals(8, WidgetText.renderedLength("h:mm a", Locale.US))
        assertEquals(5, WidgetText.renderedLength("HH:mm", Locale.US))
        assertEquals(11, WidgetText.renderedLength("h:mm:ss a", Locale.US))
    }

    @Test
    fun longerLocalizedDayPeriodsAreCounted() {
        val spanish = WidgetText.renderedLength("h:mm a", Locale.forLanguageTag("es-ES"))
        assertTrue("got $spanish", spanish >= 8)
    }
}
