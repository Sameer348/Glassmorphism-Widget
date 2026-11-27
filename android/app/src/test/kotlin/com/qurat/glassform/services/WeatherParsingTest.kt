package com.qurat.glassform.services

import com.qurat.glassform.widgets.TemperatureUnit
import com.qurat.glassform.widgets.WidgetDesignParser
import com.qurat.glassform.widgets.weather.WeatherRenderer
import org.json.JSONObject
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test
import java.time.LocalDate
import java.time.ZoneId
import java.util.Locale

class WeatherParsingTest {
    /** Trimmed shape of a real `locationforecast/2.0/compact` response. */
    private fun entry(time: String, temp: Double, symbol: String) = """
        {"time":"$time","data":{"instant":{"details":{"air_temperature":$temp}},
         "next_1_hours":{"summary":{"symbol_code":"$symbol"}}}}
    """
    private val body = """
        {"type":"Feature","properties":{"timeseries":[
          ${entry("2026-11-26T09:00:00Z", 4.4, "cloudy")},
          ${entry("2026-11-26T12:00:00Z", 7.6, "partlycloudy_day")},
          ${entry("2026-11-26T18:00:00Z", 2.1, "lightrain")},
          ${entry("2026-11-27T12:00:00Z", 9.2, "clearsky_day")},
          ${entry("2026-11-28T12:00:00Z", -1.0, "heavysnowshowers_day")}
        ]}}
    """

    @Test
    fun parsesCurrentHighLowAndDailyForecast() {
        val data = MetNorwayParser.parse(body, ZoneId.of("UTC"), fetchedAt = 42)!!
        assertEquals(4, data.temperatureC)
        assertEquals(WeatherCondition.CLOUDY, data.condition)
        assertEquals(8, data.highC) // 7.6 at 12:00; tomorrow noon is beyond 24h
        assertEquals(2, data.lowC)
        assertEquals(3, data.forecast.size)
        assertEquals(LocalDate.of(2026, 11, 26), data.forecast[0].date)
        assertEquals(WeatherCondition.PARTLY_CLOUDY, data.forecast[0].condition) // noon symbol
        assertEquals(WeatherCondition.SNOW, data.forecast[2].condition)
        assertEquals(42L, data.fetchedAt)
    }

    @Test
    fun rejectsMalformedBodies() {
        assertNull(MetNorwayParser.parse("{}", ZoneId.of("UTC"), 0))
        assertNull(MetNorwayParser.parse("not json", ZoneId.of("UTC"), 0))
        assertNull(MetNorwayParser.parse("""{"properties":{"timeseries":[]}}""", ZoneId.of("UTC"), 0))
    }

    @Test
    fun mapsMetSymbols() {
        assertEquals(WeatherCondition.SUNNY, WeatherCondition.fromMetSymbol("clearsky_night"))
        assertEquals(WeatherCondition.PARTLY_CLOUDY, WeatherCondition.fromMetSymbol("fair_day"))
        assertEquals(WeatherCondition.RAIN, WeatherCondition.fromMetSymbol("lightrainshowers_day"))
        assertEquals(WeatherCondition.SNOW, WeatherCondition.fromMetSymbol("sleet"))
        assertEquals(WeatherCondition.STORM, WeatherCondition.fromMetSymbol("rainandthunder"))
        assertEquals(WeatherCondition.CLOUDY, WeatherCondition.fromMetSymbol("fog"))
        assertEquals(WeatherCondition.CLOUDY, WeatherCondition.fromMetSymbol(null))
    }

    @Test
    fun cachesRoundTrip() {
        val data = MetNorwayParser.parse(body, ZoneId.of("UTC"), 7)!!
        assertEquals(data, WeatherData.fromJson(JSONObject(data.toJson().toString())))
    }

    @Test
    fun roundsCoordinatesToAboutOneKilometre() {
        assertEquals(59.91, WeatherService.roundCoordinate(59.91372), 0.0)
        assertEquals(-33.87, WeatherService.roundCoordinate(-33.8688), 0.0)
    }

    @Test
    fun convertsUnits() {
        assertTrue(WeatherRenderer.usesFahrenheit(TemperatureUnit.SYSTEM, Locale.US))
        assertFalse(WeatherRenderer.usesFahrenheit(TemperatureUnit.SYSTEM, Locale.UK))
        assertEquals("70°", WeatherRenderer.temperature(21, TemperatureUnit.FAHRENHEIT))
        assertEquals("21°", WeatherRenderer.temperature(21, TemperatureUnit.CELSIUS))
    }

    @Test
    fun parsesWeatherOptionsFromDesigns() {
        val design = WidgetDesignParser.parse(
            JSONObject(
                """{"schemaVersion":1,"id":"w","type":"weather","options":{"kind":"weather",
                   "unit":"fahrenheit","showForecast":true,"placeName":"Oslo","placeCountry":"NO",
                   "latitude":59.91,"longitude":10.75}}""",
            ),
        )!!
        assertEquals(TemperatureUnit.FAHRENHEIT, design.weather.unit)
        assertTrue(design.weather.showForecast)
        assertTrue(design.weather.hasPlace)
        assertEquals(59.91, design.weather.latitude!!, 0.0)

        val noPlace = WidgetDesignParser.parse(
            JSONObject("""{"schemaVersion":1,"id":"w","type":"weather","options":{"kind":"weather"}}"""),
        )!!
        assertFalse(noPlace.weather.hasPlace)
    }
}
