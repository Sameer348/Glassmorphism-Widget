package com.qurat.glassform.widgets

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Test
import java.io.File

/**
 * Parses the shared contract fixture that the Dart test
 * `test/contract/designs_contract_test.dart` pins byte for byte. If Dart
 * changes the format, that test fails; if this parser drifts, this one does.
 */
class DesignsContractTest {
    private val designs: Map<String, WidgetDesign> by lazy {
        // Gradle runs unit tests from android/app.
        val fixture = File("../../test/fixtures/contract/designs_v1.json")
        WidgetDesignParser.parseDocument(fixture.readText())
    }

    private fun design(widgetId: String) = designs.getValue("contract_$widgetId")

    @Test
    fun everyNativeKindIsPresent() {
        assertEquals(6, designs.size)
        for (kind in WidgetKind.entries) {
            assert(designs.values.any { kind.accepts(it) }) { "no design for $kind" }
        }
    }

    @Test
    fun clockStyleAndOptions() {
        val clock = design("clock_minimal_digital")
        assertEquals("Night clock", clock.name)
        assertEquals("digitalClock", clock.type)
        assertEquals(0xFF38C6F4.toInt(), clock.colors.text)
        assertEquals(WidgetFont.SERIF, clock.typography.font)
        assertEquals(FontWeight.BOLD, clock.typography.weight)
        assertEquals(1.2f, clock.typography.scale, 1e-6f)
        assertEquals(Alignment.END, clock.layout.alignment)
        assertEquals(TimeFormat.H24, clock.clock.timeFormat)
        assertEquals(true, clock.clock.showSeconds)
    }

    @Test
    fun batteryGlassAndDisplay() {
        val battery = design("battery_ring")
        assertEquals(BatteryDisplay.RING, battery.battery.display)
        assertFalse(battery.battery.showChargingStatus)
        assertEquals(0.4f, battery.glass.opacity, 1e-6f)
        assertEquals(12f, battery.glass.cornerRadius, 1e-6f)
    }

    @Test
    fun weatherPlaceAndUnit() {
        val weather = design("weather_current").weather
        assertEquals(TemperatureUnit.FAHRENHEIT, weather.unit)
        assertEquals("Oslo", weather.placeName)
        assertEquals(59.91, weather.latitude!!, 1e-9)
        assertEquals(10.75, weather.longitude!!, 1e-9)
    }

    @Test
    fun calendarAndPhotoOptions() {
        val calendar = design("calendar_upcoming").calendar
        assertEquals(CalendarView.AGENDA, calendar.view)
        assertEquals(4, calendar.maxEvents)
        assertFalse(calendar.weekStartsMonday)
        val photo = design("photo_collage").photo
        assertEquals(4, photo.photoCount)
        assertEquals(listOf("a.jpg", "b.jpg"), photo.photos)
    }
}
