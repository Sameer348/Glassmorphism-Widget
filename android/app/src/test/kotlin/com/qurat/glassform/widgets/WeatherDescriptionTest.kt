package com.qurat.glassform.widgets

import com.qurat.glassform.services.WeatherCondition
import com.qurat.glassform.widgets.weather.WeatherRenderer
import org.json.JSONObject
import org.junit.Assert.assertEquals
import org.junit.Test

/** TalkBack must read the state the widget draws (found on a real device). */
class WeatherDescriptionTest {
    private val labels = WeatherRenderer.Labels(
        conditions = WeatherCondition.entries.associateWith { it.name },
        choosePlace = "Choose a place",
        updating = "Updating…",
        unavailable = "Weather unavailable right now",
        updatedAt = { "Updated $it" },
        highLow = { h, l -> "H $h L $l" },
    )

    private fun design(options: String) = WidgetDesignParser.parse(
        JSONObject("""{"schemaVersion":1,"id":"x","type":"weather","options":$options}"""),
    )!!

    private val oslo = design(
        """{"kind":"weather","placeName":"Oslo","placeCountry":"NO","latitude":59.91,"longitude":10.75}""",
    )

    @Test
    fun failedFetchIsAnnouncedAsUnavailable() {
        assertEquals(
            "Oslo. Weather unavailable right now",
            WeatherRenderer.describe(labels, oslo, null, failed = true),
        )
    }

    @Test
    fun pendingFetchIsAnnouncedAsUpdating() {
        assertEquals("Oslo. Updating…", WeatherRenderer.describe(labels, oslo, null, failed = false))
    }

    @Test
    fun noPlaceAsksToChooseOne() {
        assertEquals(
            "Choose a place",
            WeatherRenderer.describe(labels, design("""{"kind":"weather"}"""), null, failed = false),
        )
    }
}
