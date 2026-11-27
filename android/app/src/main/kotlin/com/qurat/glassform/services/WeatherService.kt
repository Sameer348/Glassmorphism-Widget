package com.qurat.glassform.services

import android.content.Context
import org.json.JSONObject
import java.net.HttpURLConnection
import java.net.URL
import java.time.ZoneId
import java.util.Locale
import kotlin.math.roundToInt

/**
 * The app's only network client. Fetches MET Norway forecasts for a chosen
 * city.
 *
 * Privacy: sends only the city's coordinates rounded to 2 decimals (about
 * 1 km) and the app's User-Agent (required by MET's terms). No user
 * identifiers, no cookies. Responses are cached per place and not
 * re-requested before MET's `Expires` time and at least [MIN_INTERVAL_MS].
 */
object WeatherService {
    // TODO(release): replace the placeholder contact URL (see DEVELOPMENT.md).
    const val USER_AGENT = "Glassform/1.0 (+https://example.com/glassform)"
    private const val ENDPOINT = "https://api.met.no/weatherapi/locationforecast/2.0/compact"
    private const val MIN_INTERVAL_MS = 60 * 60 * 1000L
    private const val TIMEOUT_MS = 8_000

    fun roundCoordinate(value: Double): Double = (value * 100).roundToInt() / 100.0

    /** True when the last attempt for this place failed recently and nothing is cached. */
    fun recentlyFailed(context: Context, lat: Double, lon: Double): Boolean {
        val at = WeatherCache(context).failedAt(roundCoordinate(lat), roundCoordinate(lon)) ?: return false
        return System.currentTimeMillis() - at < 2 * 60 * 60 * 1000L
    }

    /** Cached data for a place, if any (possibly stale). */
    fun cached(context: Context, lat: Double, lon: Double): WeatherData? =
        WeatherCache(context).entry(roundCoordinate(lat), roundCoordinate(lon))?.data

    /**
     * Returns fresh-enough data, fetching only when the cache has expired.
     * Never throws; on failure returns whatever is cached.
     */
    fun load(context: Context, lat: Double, lon: Double): WeatherData? {
        val rLat = roundCoordinate(lat)
        val rLon = roundCoordinate(lon)
        val cache = WeatherCache(context)
        val entry = cache.entry(rLat, rLon)
        val now = System.currentTimeMillis()
        if (entry != null && now < maxOf(entry.expiresAt, entry.data.fetchedAt + MIN_INTERVAL_MS)) {
            return entry.data
        }
        val fetched = runCatching { fetch(cache, rLat, rLon, entry, now) }.getOrNull()
        if (fetched == null) cache.markFailed(rLat, rLon, now) else cache.clearFailure(rLat, rLon)
        return fetched ?: entry?.data
    }

    private fun fetch(
        cache: WeatherCache,
        lat: Double,
        lon: Double,
        previous: WeatherCache.Entry?,
        now: Long,
    ): WeatherData? {
        val url = URL(String.format(Locale.US, "%s?lat=%.2f&lon=%.2f", ENDPOINT, lat, lon))
        val connection = (url.openConnection() as HttpURLConnection).apply {
            connectTimeout = TIMEOUT_MS
            readTimeout = TIMEOUT_MS
            useCaches = false
            setRequestProperty("User-Agent", USER_AGENT)
            previous?.lastModified?.let { setRequestProperty("If-Modified-Since", it) }
        }
        try {
            val expires = connection.getHeaderFieldDate("Expires", now + MIN_INTERVAL_MS)
            when (connection.responseCode) {
                HttpURLConnection.HTTP_NOT_MODIFIED -> {
                    previous ?: return null
                    val refreshed = previous.data.copy(fetchedAt = now)
                    cache.save(lat, lon, WeatherCache.Entry(refreshed, expires, previous.lastModified))
                    return refreshed
                }
                HttpURLConnection.HTTP_OK -> {
                    val body = connection.inputStream.bufferedReader().use { it.readText() }
                    val data = MetNorwayParser.parse(body, ZoneId.systemDefault(), now) ?: return null
                    cache.save(lat, lon, WeatherCache.Entry(data, expires, connection.getHeaderField("Last-Modified")))
                    return data
                }
                else -> return null // 403 (bad User-Agent), 429, 5xx: retry next refresh.
            }
        } finally {
            connection.disconnect()
        }
    }
}

/** Per-place forecast cache in app-private storage. */
class WeatherCache(context: Context) {
    data class Entry(val data: WeatherData, val expiresAt: Long, val lastModified: String?)

    private val prefs = context.applicationContext
        .getSharedPreferences("glassform_weather", Context.MODE_PRIVATE)

    private fun key(lat: Double, lon: Double) = String.format(Locale.US, "%.2f,%.2f", lat, lon)

    fun entry(lat: Double, lon: Double): Entry? {
        val json = prefs.getString(key(lat, lon), null) ?: return null
        return runCatching {
            val obj = JSONObject(json)
            val data = WeatherData.fromJson(obj.getJSONObject("data")) ?: return null
            Entry(data, obj.getLong("expires"), obj.optString("lastModified").takeIf { it.isNotEmpty() })
        }.getOrNull()
    }

    fun failedAt(lat: Double, lon: Double): Long? =
        prefs.getLong("failed." + key(lat, lon), 0L).takeIf { it > 0 }

    fun markFailed(lat: Double, lon: Double, at: Long) {
        prefs.edit().putLong("failed." + key(lat, lon), at).apply()
    }

    fun clearFailure(lat: Double, lon: Double) {
        prefs.edit().remove("failed." + key(lat, lon)).apply()
    }

    fun save(lat: Double, lon: Double, entry: Entry) {
        val json = JSONObject()
            .put("data", entry.data.toJson())
            .put("expires", entry.expiresAt)
            .put("lastModified", entry.lastModified ?: "")
        prefs.edit().putString(key(lat, lon), json.toString()).apply()
    }
}
