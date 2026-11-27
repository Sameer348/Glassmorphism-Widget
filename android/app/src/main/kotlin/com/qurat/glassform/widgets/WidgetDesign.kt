package com.qurat.glassform.widgets

import android.graphics.Color
import org.json.JSONObject

/*
 * Kotlin mirror of the Flutter `WidgetConfig` JSON contract (schema v1).
 * Only the fields Android widgets render are modelled. Every field has the
 * same default as the Dart model, so partial or older documents still load.
 */

data class GlassStyle(
    val tint: Int = Color.WHITE,
    val opacity: Float = 0.16f,
    val borderEnabled: Boolean = true,
    val borderOpacity: Float = 0.22f,
    val borderWidth: Float = 1f,
    val cornerRadius: Float = 24f,
    val gradientEnabled: Boolean = false,
    val gradientColor: Int = 0xFF8B6CFF.toInt(),
)

data class WidgetColors(
    val text: Int = Color.WHITE,
    val secondaryText: Int = 0xB3FFFFFF.toInt(),
    val accent: Int = 0xFF8B6CFF.toInt(),
)

enum class WidgetFont { SYSTEM, SERIF, MONO }

enum class FontWeight { LIGHT, REGULAR, MEDIUM, BOLD }

data class Typography(
    val font: WidgetFont = WidgetFont.SYSTEM,
    val weight: FontWeight = FontWeight.REGULAR,
    val scale: Float = 1f,
)

enum class Alignment { START, CENTER, END }

enum class LayoutStyle { COMPACT, STANDARD, DETAILED }

data class Layout(
    val alignment: Alignment = Alignment.START,
    val padding: Float = 16f,
    val style: LayoutStyle = LayoutStyle.STANDARD,
)

enum class TimeFormat { SYSTEM, H12, H24 }

data class ClockOptions(
    val timeFormat: TimeFormat = TimeFormat.SYSTEM,
    val showSeconds: Boolean = false,
    val showDate: Boolean = true,
)

enum class BatteryDisplay { TEXT, RING }

enum class TemperatureUnit { SYSTEM, CELSIUS, FAHRENHEIT }

data class WeatherOptions(
    val unit: TemperatureUnit = TemperatureUnit.SYSTEM,
    val showCondition: Boolean = true,
    val showForecast: Boolean = false,
    val showHighLow: Boolean = true,
    val placeName: String = "",
    val latitude: Double? = null,
    val longitude: Double? = null,
) {
    val hasPlace: Boolean
        get() = placeName.isNotEmpty() && latitude != null && longitude != null &&
            latitude in -90.0..90.0 && longitude in -180.0..180.0
}

data class BatteryOptions(
    val display: BatteryDisplay = BatteryDisplay.TEXT,
    val showChargingStatus: Boolean = true,
)

enum class CalendarView { TODAY, MONTH, AGENDA }

data class CalendarOptions(
    val view: CalendarView = CalendarView.TODAY,
    val maxEvents: Int = 3,
    val weekStartsMonday: Boolean = true,
)

data class PhotoOptions(
    val photoCount: Int = 1,
    val photos: List<String> = emptyList(),
)

data class WidgetDesign(
    /** Saved design id, or null for a built-in default look. */
    val id: String?,
    val widgetId: String,
    val type: String,
    val name: String,
    val glass: GlassStyle = GlassStyle(),
    val colors: WidgetColors = WidgetColors(),
    val typography: Typography = Typography(),
    val layout: Layout = Layout(),
    val clock: ClockOptions = ClockOptions(),
    val battery: BatteryOptions = BatteryOptions(),
    val weather: WeatherOptions = WeatherOptions(),
    val calendar: CalendarOptions = CalendarOptions(),
    val photo: PhotoOptions = PhotoOptions(),
)

/** Parses the shared JSON. Returns null for anything it cannot trust. */
object WidgetDesignParser {
    const val SUPPORTED_SCHEMA_VERSION = 1

    /** Parses `{"schemaVersion": 1, "designs": {id: config}}` from Flutter. */
    fun parseDocument(text: String?): Map<String, WidgetDesign> {
        if (text.isNullOrBlank()) return emptyMap()
        val root = runCatching { JSONObject(text) }.getOrNull() ?: return emptyMap()
        val designs = root.optJSONObject("designs") ?: return emptyMap()
        val result = LinkedHashMap<String, WidgetDesign>()
        for (key in designs.keys()) {
            val design = designs.optJSONObject(key)?.let(::parse) ?: continue
            result[key] = design
        }
        return result
    }

    fun parse(json: JSONObject): WidgetDesign? {
        val version = json.optInt("schemaVersion", -1)
        // Newer schemas may change meaning; never guess. Callers fall back.
        if (version < 1 || version > SUPPORTED_SCHEMA_VERSION) return null
        val id = json.optString("id").takeIf { it.isNotEmpty() } ?: return null
        val type = json.optString("type").takeIf { it.isNotEmpty() } ?: return null
        val glass = json.optJSONObject("glass")
        val colors = json.optJSONObject("colors")
        val typography = json.optJSONObject("typography")
        val layout = json.optJSONObject("layout")
        val options = json.optJSONObject("options")
        val g = GlassStyle()
        val c = WidgetColors()
        val t = Typography()
        val l = Layout()
        return WidgetDesign(
            id = id,
            widgetId = json.optString("widgetId"),
            type = type,
            name = json.optString("name"),
            glass = GlassStyle(
                tint = glass.color("tint", g.tint),
                opacity = glass.fraction("opacity", g.opacity),
                borderEnabled = glass.bool("borderEnabled", g.borderEnabled),
                borderOpacity = glass.fraction("borderOpacity", g.borderOpacity),
                borderWidth = glass.float("borderWidth", g.borderWidth, 0f, 8f),
                cornerRadius = glass.float("cornerRadius", g.cornerRadius, 0f, 60f),
                gradientEnabled = glass.bool("gradientEnabled", g.gradientEnabled),
                gradientColor = glass.color("gradientColor", g.gradientColor),
            ),
            colors = WidgetColors(
                text = colors.color("text", c.text),
                secondaryText = colors.color("secondaryText", c.secondaryText),
                accent = colors.color("accent", c.accent),
            ),
            typography = Typography(
                font = typography.enum("font", t.font),
                weight = typography.enum("weight", t.weight),
                scale = typography.float("scale", t.scale, 0.5f, 2f),
            ),
            layout = Layout(
                alignment = layout.enum("alignment", l.alignment),
                padding = layout.float("padding", l.padding, 0f, 40f),
                style = layout.enum("style", l.style),
            ),
            clock = ClockOptions(
                timeFormat = options.enum("timeFormat", TimeFormat.SYSTEM),
                showSeconds = options.bool("showSeconds", false),
                showDate = options.bool("showDate", true),
            ),
            battery = BatteryOptions(
                display = options.enum("display", BatteryDisplay.TEXT),
                showChargingStatus = options.bool("showChargingStatus", true),
            ),
            weather = WeatherOptions(
                unit = options.enum("unit", TemperatureUnit.SYSTEM),
                showCondition = options.bool("showCondition", true),
                showForecast = options.bool("showForecast", false),
                showHighLow = options.bool("showHighLow", true),
                placeName = options?.optString("placeName", "") ?: "",
                latitude = options.double("latitude"),
                longitude = options.double("longitude"),
            ),
            calendar = CalendarOptions(
                view = options.enum("view", CalendarView.TODAY),
                maxEvents = (options?.optInt("maxEvents", 3) ?: 3).coerceIn(1, 8),
                weekStartsMonday = options.bool("weekStartsMonday", true),
            ),
            photo = PhotoOptions(
                photoCount = (options?.optInt("photoCount", 1) ?: 1).coerceIn(1, 4),
                photos = options?.optJSONArray("photos")?.let { array ->
                    (0 until array.length()).mapNotNull { array.optString(it).takeIf(String::isNotBlank) }
                } ?: emptyList(),
            ),
        )
    }

    /** Parses `#AARRGGBB` / `#RRGGBB`. */
    fun parseColor(value: String?): Int? {
        if (value == null || !value.startsWith("#")) return null
        val hex = value.substring(1)
        val argb = when (hex.length) {
            6 -> "FF$hex"
            8 -> hex
            else -> return null
        }
        return argb.toLongOrNull(16)?.toInt()
    }

    private fun JSONObject?.color(key: String, fallback: Int): Int =
        parseColor(this?.optString(key, "")) ?: fallback

    private fun JSONObject?.bool(key: String, fallback: Boolean): Boolean =
        if (this != null && has(key)) optBoolean(key, fallback) else fallback

    private fun JSONObject?.float(key: String, fallback: Float, min: Float, max: Float): Float {
        if (this == null || !has(key)) return fallback
        val value = optDouble(key, Double.NaN)
        return if (value.isNaN()) fallback else value.toFloat().coerceIn(min, max)
    }

    private fun JSONObject?.double(key: String): Double? {
        if (this == null || !has(key) || isNull(key)) return null
        return optDouble(key, Double.NaN).takeUnless { it.isNaN() }
    }

    private fun JSONObject?.fraction(key: String, fallback: Float) = float(key, fallback, 0f, 1f)

    private inline fun <reified T : Enum<T>> JSONObject?.enum(key: String, fallback: T): T {
        val raw = this?.optString(key, "") ?: return fallback
        return enumValues<T>().firstOrNull { it.name.replace("_", "").equals(raw, ignoreCase = true) }
            ?: fallback
    }
}
