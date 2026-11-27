package com.qurat.glassform.widgets

import org.json.JSONObject
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test

class CalendarPhotoOptionsTest {
    private fun parse(options: String) = WidgetDesignParser.parse(
        JSONObject("""{"schemaVersion":1,"id":"x","type":"calendar","options":$options}"""),
    )!!

    @Test
    fun parsesCalendarOptions() {
        val design = parse("""{"kind":"calendar","view":"agenda","maxEvents":4,"weekStartsMonday":false}""")
        assertEquals(CalendarView.AGENDA, design.calendar.view)
        assertEquals(4, design.calendar.maxEvents)
        assertEquals(false, design.calendar.weekStartsMonday)
    }

    @Test
    fun clampsEventCountAndDefaultsView() {
        val design = parse("""{"kind":"calendar","maxEvents":99,"view":"bogus"}""")
        assertEquals(8, design.calendar.maxEvents)
        assertEquals(CalendarView.TODAY, design.calendar.view)
    }

    @Test
    fun parsesPhotoNamesAndSkipsBlanks() {
        val design = parse("""{"kind":"photo","photoCount":4,"photos":["a.jpg","","b.jpg"]}""")
        assertEquals(4, design.photo.photoCount)
        assertEquals(listOf("a.jpg", "b.jpg"), design.photo.photos)
        assertTrue(parse("""{"kind":"photo"}""").photo.photos.isEmpty())
    }

    @Test
    fun newKindsAcceptTheirTypes() {
        assertTrue(WidgetKind.CALENDAR.accepts(WidgetKind.CALENDAR.defaultDesign))
        assertTrue(WidgetKind.PHOTO.accepts(WidgetKind.PHOTO.defaultDesign))
        assertEquals(WidgetKind.CALENDAR, WidgetKind.fromId("calendar"))
        assertEquals(WidgetKind.PHOTO, WidgetKind.fromId("photo"))
    }
}
