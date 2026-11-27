package com.qurat.glassform.widgets

import android.appwidget.AppWidgetProvider
import com.qurat.glassform.widgets.battery.BatteryWidget
import com.qurat.glassform.widgets.clock.DateClockWidget
import com.qurat.glassform.widgets.clock.DigitalClockWidget
import com.qurat.glassform.widgets.calendar.CalendarWidget
import com.qurat.glassform.widgets.photo.PhotoWidget
import com.qurat.glassform.widgets.weather.WeatherWidget

/**
 * Native widget kinds. [id] matches `NativeWidgetKind` in Dart. Each kind
 * renders saved designs whose `type` is in [types].
 */
enum class WidgetKind(
    val id: String,
    val types: Set<String>,
    val provider: Class<out AppWidgetProvider>,
) {
    DIGITAL_CLOCK("digitalClock", setOf("digitalClock", "clock"), DigitalClockWidget::class.java),
    DATE_CLOCK("dateClock", setOf("date"), DateClockWidget::class.java),
    BATTERY("battery", setOf("battery"), BatteryWidget::class.java),
    WEATHER("weather", setOf("weather"), WeatherWidget::class.java),
    CALENDAR("calendar", setOf("calendar"), CalendarWidget::class.java),
    PHOTO("photo", setOf("photo"), PhotoWidget::class.java);

    fun accepts(design: WidgetDesign) = design.type in types

    /** Look used until the user picks a saved design; mirrors the catalog defaults. */
    val defaultDesign: WidgetDesign
        get() = when (this) {
            DIGITAL_CLOCK -> WidgetDesign(
                id = null,
                widgetId = "clock_minimal_digital",
                type = "digitalClock",
                name = "Minimal Digital",
                typography = Typography(weight = FontWeight.LIGHT),
                layout = Layout(alignment = Alignment.CENTER, style = LayoutStyle.COMPACT),
                clock = ClockOptions(showDate = false),
            )
            DATE_CLOCK -> WidgetDesign(
                id = null,
                widgetId = "clock_date_time",
                type = "date",
                name = "Date + Time",
            )
            BATTERY -> WidgetDesign(
                id = null,
                widgetId = "battery_charging",
                type = "battery",
                name = "Battery + Charging",
                layout = Layout(style = LayoutStyle.DETAILED),
            )
            // No place yet: the widget asks the user to choose one in the app.
            WEATHER -> WidgetDesign(
                id = null,
                widgetId = "weather_current",
                type = "weather",
                name = "Current Weather",
            )
            CALENDAR -> WidgetDesign(
                id = null,
                widgetId = "calendar_today",
                type = "calendar",
                name = "Today",
                layout = Layout(alignment = Alignment.CENTER),
            )
            // No photos yet: shows a prompt to choose them in the app.
            PHOTO -> WidgetDesign(id = null, widgetId = "photo_single", type = "photo", name = "Single Photo")
        }

    companion object {
        fun fromId(id: String?): WidgetKind? = entries.firstOrNull { it.id == id }
    }
}
