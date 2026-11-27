package com.qurat.glassform.services

import org.json.JSONArray
import org.json.JSONObject
import java.time.Instant
import java.time.LocalDate
import java.time.LocalTime
import java.time.ZoneId
import kotlin.math.abs
import kotlin.math.roundToInt

/** Conditions Glassform draws; mirrors `WeatherCondition` in Dart and Swift. */
enum class WeatherCondition {
    SUNNY, PARTLY_CLOUDY, CLOUDY, RAIN, SNOW, STORM;

    companion object {
        /** Maps a MET Norway `symbol_code` (e.g. `lightrainshowers_day`). */
        fun fromMetSymbol(symbol: String?): WeatherCondition {
            val s = symbol?.substringBefore('_') ?: return CLOUDY
            return when {
                "thunder" in s -> STORM
                "snow" in s || "sleet" in s -> SNOW
                "rain" in s -> RAIN
                s == "clearsky" -> SUNNY
                s == "fair" || s == "partlycloudy" -> PARTLY_CLOUDY
                else -> CLOUDY // cloudy, fog
            }
        }
    }
}

data class ForecastDay(val date: LocalDate, val condition: WeatherCondition, val highC: Int)

data class WeatherData(
    val temperatureC: Int,
    val highC: Int,
    val lowC: Int,
    val condition: WeatherCondition,
    val forecast: List<ForecastDay>,
    /** When MET produced this data was fetched (epoch millis). */
    val fetchedAt: Long,
) {
    fun toJson(): JSONObject = JSONObject()
        .put("t", temperatureC).put("hi", highC).put("lo", lowC)
        .put("c", condition.name).put("at", fetchedAt)
        .put("f", JSONArray(forecast.map {
            JSONObject().put("d", it.date.toString()).put("c", it.condition.name).put("hi", it.highC)
        }))

    companion object {
        fun fromJson(json: JSONObject): WeatherData? = runCatching {
            val days = json.getJSONArray("f")
            WeatherData(
                temperatureC = json.getInt("t"),
                highC = json.getInt("hi"),
                lowC = json.getInt("lo"),
                condition = WeatherCondition.valueOf(json.getString("c")),
                forecast = (0 until days.length()).map {
                    val d = days.getJSONObject(it)
                    ForecastDay(
                        LocalDate.parse(d.getString("d")),
                        WeatherCondition.valueOf(d.getString("c")),
                        d.getInt("hi"),
                    )
                },
                fetchedAt = json.getLong("at"),
            )
        }.getOrNull()
    }
}

/** Parses MET Norway's `locationforecast/2.0/compact` response. */
object MetNorwayParser {
    fun parse(body: String, zone: ZoneId, fetchedAt: Long): WeatherData? = runCatching {
        val series = JSONObject(body).getJSONObject("properties").getJSONArray("timeseries")
        data class Point(val time: Instant, val temp: Double, val symbol: String?)
        val points = (0 until series.length()).mapNotNull { index ->
            val entry = series.getJSONObject(index)
            val data = entry.getJSONObject("data")
            val temp = data.getJSONObject("instant").getJSONObject("details")
                .optDouble("air_temperature", Double.NaN)
            if (temp.isNaN()) return@mapNotNull null
            val symbol = listOf("next_1_hours", "next_6_hours", "next_12_hours")
                .firstNotNullOfOrNull { key ->
                    data.optJSONObject(key)?.optJSONObject("summary")?.optString("symbol_code")
                        ?.takeIf { it.isNotEmpty() }
                }
            Point(Instant.parse(entry.getString("time")), temp, symbol)
        }
        if (points.isEmpty()) return@runCatching null

        val now = points.first()
        val next24 = points.filter { it.time <= now.time.plusSeconds(24 * 3600) }
        val byDay = points.groupBy { it.time.atZone(zone).toLocalDate() }
        val forecast = byDay.entries.take(5).map { (date, dayPoints) ->
            // Use the symbol closest to local noon as the day's condition.
            val noon = dayPoints.minBy {
                abs(it.time.atZone(zone).toLocalTime().toSecondOfDay() - LocalTime.NOON.toSecondOfDay())
            }
            ForecastDay(
                date,
                WeatherCondition.fromMetSymbol(noon.symbol),
                dayPoints.maxOf { it.temp }.roundToInt(),
            )
        }
        WeatherData(
            temperatureC = now.temp.roundToInt(),
            highC = next24.maxOf { it.temp }.roundToInt(),
            lowC = next24.minOf { it.temp }.roundToInt(),
            condition = WeatherCondition.fromMetSymbol(now.symbol),
            forecast = forecast,
            fetchedAt = fetchedAt,
        )
    }.getOrNull()
}
