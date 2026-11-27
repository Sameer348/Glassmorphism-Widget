package com.qurat.glassform.widgets.weather

import android.content.Context
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.Path
import android.graphics.RectF
import com.qurat.glassform.R
import com.qurat.glassform.services.WeatherCondition
import com.qurat.glassform.services.WeatherData
import com.qurat.glassform.widgets.Alignment
import com.qurat.glassform.widgets.LayoutStyle
import com.qurat.glassform.widgets.TemperatureUnit
import com.qurat.glassform.widgets.WidgetDesign
import com.qurat.glassform.widgets.WidgetSizing
import com.qurat.glassform.widgets.WidgetTypefaces
import java.time.format.TextStyle
import java.util.Locale
import kotlin.math.cos
import kotlin.math.min
import kotlin.math.roundToInt
import kotlin.math.sin

/** Draws weather content in reference units, mirroring Flutter's `WeatherContent`. */
object WeatherRenderer {
    data class Labels(
        val conditions: Map<WeatherCondition, String>,
        val choosePlace: String,
        val updating: String,
        val unavailable: String,
        val updatedAt: (String) -> String,
        val highLow: (String, String) -> String,
    ) {
        companion object {
            fun from(context: Context) = Labels(
                conditions = mapOf(
                    WeatherCondition.SUNNY to context.getString(R.string.weather_sunny),
                    WeatherCondition.PARTLY_CLOUDY to context.getString(R.string.weather_partly_cloudy),
                    WeatherCondition.CLOUDY to context.getString(R.string.weather_cloudy),
                    WeatherCondition.RAIN to context.getString(R.string.weather_rain),
                    WeatherCondition.SNOW to context.getString(R.string.weather_snow),
                    WeatherCondition.STORM to context.getString(R.string.weather_storm),
                ),
                choosePlace = context.getString(R.string.weather_choose_place),
                updating = context.getString(R.string.weather_updating),
                unavailable = context.getString(R.string.weather_unavailable),
                updatedAt = { context.getString(R.string.weather_updated_at, it) },
                highLow = { hi, lo -> context.getString(R.string.weather_high_low, hi, lo) },
            )
        }
    }

    private const val STALE_MS = 3 * 60 * 60 * 1000L

    fun usesFahrenheit(unit: TemperatureUnit, locale: Locale = Locale.getDefault()): Boolean =
        when (unit) {
            TemperatureUnit.FAHRENHEIT -> true
            TemperatureUnit.CELSIUS -> false
            TemperatureUnit.SYSTEM -> locale.country in setOf("US", "LR", "BS", "BZ", "KY", "PW")
        }

    fun temperature(celsius: Int, unit: TemperatureUnit): String {
        val value = if (usesFahrenheit(unit)) (celsius * 9 / 5.0 + 32).roundToInt() else celsius
        return "$value°"
    }

    fun describe(context: Context, design: WidgetDesign, data: WeatherData?, failed: Boolean = false): String =
        describe(Labels.from(context), design, data, failed)

    /**
     * What TalkBack reads: the same state [draw] shows. [failed] must be the
     * value passed to [draw], or the widget would say "Updating…" while it
     * shows "Weather unavailable".
     */
    fun describe(labels: Labels, design: WidgetDesign, data: WeatherData?, failed: Boolean): String {
        val options = design.weather
        if (data == null) {
            if (!options.hasPlace) return labels.choosePlace
            return "${options.placeName}. ${if (failed) labels.unavailable else labels.updating}"
        }
        return "${options.placeName} ${temperature(data.temperatureC, options.unit)} " +
            labels.conditions.getValue(data.condition)
    }

    fun draw(
        canvas: Canvas,
        design: WidgetDesign,
        data: WeatherData?,
        sizing: WidgetSizing,
        pxPerDp: Float,
        labels: Labels,
        failed: Boolean = false,
    ) {
        val unit = sizing.fit * pxPerDp
        val scale = design.typography.scale
        val pad = design.layout.padding * unit
        val area = RectF(pad, pad, canvas.width - pad, canvas.height - pad)
        val colors = design.colors
        val options = design.weather
        val align = design.layout.alignment

        fun paint(color: Int, size: Float) = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            this.color = color
            textSize = size * scale * unit
            typeface = WidgetTypefaces.typeface(design.typography)
        }
        fun x(width: Float) = when (align) {
            Alignment.START -> area.left
            Alignment.CENTER -> area.centerX() - width / 2
            Alignment.END -> area.right - width
        }
        fun fit(p: Paint, text: String, maxWidth: Float) {
            val w = p.measureText(text)
            if (w > maxWidth && w > 0) p.textSize *= maxWidth / w
        }
        fun line(text: String, p: Paint, baseline: Float, width: Float = area.width()) {
            fit(p, text, width)
            canvas.drawText(text, x(p.measureText(text)), baseline, p)
        }

        if (data == null) {
            // No place chosen, or nothing fetched yet.
            val p = paint(colors.secondaryText, 14f)
            val message = when {
                !options.hasPlace -> labels.choosePlace
                failed -> labels.unavailable
                else -> labels.updating
            }
            line(message, p, area.centerY())
            if (options.hasPlace) line(options.placeName, paint(colors.text, 15f), area.top + 15 * scale * unit)
            return
        }

        val temp = temperature(data.temperatureC, options.unit)
        if (design.layout.style == LayoutStyle.COMPACT) {
            val icon = 40 * unit
            drawIcon(canvas, data.condition, area.centerX() - icon / 2, area.top, icon, colors.accent)
            val p = paint(colors.text, 54f)
            line(temp, p, area.bottom - p.descent())
            return
        }

        val wideForecast = options.showForecast && sizing.isWide && data.forecast.size >= 2
        val summaryRight = if (wideForecast) area.left + area.width() * 0.4f else area.right
        val summary = RectF(area.left, area.top, summaryRight, area.bottom)

        // Place.
        var y = summary.top
        val placeP = paint(colors.text, 15f).apply { isFakeBoldText = true }
        fit(placeP, options.placeName, summary.width())
        y += placeP.textSize
        canvas.drawText(options.placeName, summaryX(align, summary, placeP.measureText(options.placeName)), y, placeP)

        // Footer lines from the bottom up: staleness, high/low, condition.
        var bottom = summary.bottom
        val stale = System.currentTimeMillis() - data.fetchedAt > STALE_MS
        if (stale) {
            val time = java.text.DateFormat.getTimeInstance(java.text.DateFormat.SHORT)
                .format(java.util.Date(data.fetchedAt))
            val p = paint(colors.secondaryText, 11f)
            val text = labels.updatedAt(time)
            fit(p, text, summary.width())
            canvas.drawText(text, summaryX(align, summary, p.measureText(text)), bottom - p.descent(), p)
            bottom -= p.textSize * 1.3f
        }
        if (options.showHighLow) {
            val p = paint(colors.secondaryText, 13f)
            val text = labels.highLow(temperature(data.highC, options.unit), temperature(data.lowC, options.unit))
            fit(p, text, summary.width())
            canvas.drawText(text, summaryX(align, summary, p.measureText(text)), bottom - p.descent(), p)
            bottom -= p.textSize * 1.3f
        }
        val iconSize = 18 * unit
        val condText = labels.conditions.getValue(data.condition)
        val condP = paint(colors.secondaryText, 13f)
        fit(condP, condText, summary.width() - iconSize * 1.4f)
        val rowWidth = iconSize * 1.4f + if (options.showCondition) condP.measureText(condText) else 0f
        val rowX = summaryX(align, summary, rowWidth)
        val rowBaseline = bottom - condP.descent()
        drawIcon(canvas, data.condition, rowX, rowBaseline - iconSize * 0.85f, iconSize, colors.accent)
        if (options.showCondition) canvas.drawText(condText, rowX + iconSize * 1.4f, rowBaseline, condP)
        bottom -= maxOf(condP.textSize, iconSize) * 1.3f

        // Temperature fills the space between the place and the footer.
        val big = paint(colors.text, if (design.layout.style == LayoutStyle.DETAILED) 64f else 52f)
        big.typeface = WidgetTypefaces.typeface(design.typography.copy(weight = com.qurat.glassform.widgets.FontWeight.LIGHT))
        fit(big, temp, summary.width())
        val room = bottom - y
        if (big.textSize > room * 0.95f) big.textSize = room * 0.95f
        canvas.drawText(temp, summaryX(align, summary, big.measureText(temp)), y + (room + big.textSize * 0.72f) / 2, big)

        if (wideForecast) drawForecast(canvas, design, data, RectF(summaryRight + 12 * unit, area.top, area.right, area.bottom), unit)
    }

    private fun summaryX(alignment: Alignment, box: RectF, width: Float) = when (alignment) {
        Alignment.START -> box.left
        Alignment.CENTER -> box.centerX() - width / 2
        Alignment.END -> box.right - width
    }

    private fun drawForecast(canvas: Canvas, design: WidgetDesign, data: WeatherData, box: RectF, unit: Float) {
        val days = data.forecast.take(5)
        val column = box.width() / days.size
        val scale = design.typography.scale
        days.forEachIndexed { index, day ->
            val cx = box.left + column * (index + 0.5f)
            val label = day.date.dayOfWeek.getDisplayName(TextStyle.SHORT, Locale.getDefault())
            val dayP = Paint(Paint.ANTI_ALIAS_FLAG).apply {
                color = design.colors.secondaryText
                textSize = 12 * scale * unit
                typeface = WidgetTypefaces.typeface(design.typography)
            }
            val tempP = Paint(dayP).apply {
                color = design.colors.text
                textSize = 14 * scale * unit
                isFakeBoldText = true
            }
            val icon = min(20 * unit, column * 0.7f)
            val top = box.centerY() - (dayP.textSize + icon + tempP.textSize + 12 * unit) / 2
            canvas.drawText(label, cx - dayP.measureText(label) / 2, top + dayP.textSize, dayP)
            drawIcon(canvas, day.condition, cx - icon / 2, top + dayP.textSize + 6 * unit, icon, design.colors.accent)
            val t = temperature(day.highC, design.weather.unit)
            canvas.drawText(t, cx - tempP.measureText(t) / 2, top + dayP.textSize + icon + 12 * unit + tempP.textSize, tempP)
        }
    }

    /** Simple original condition glyphs drawn with paths (no icon assets). */
    fun drawIcon(canvas: Canvas, condition: WeatherCondition, left: Float, top: Float, size: Float, color: Int) {
        val stroke = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            this.color = color
            style = Paint.Style.STROKE
            strokeWidth = size * 0.09f
            strokeCap = Paint.Cap.ROUND
        }
        val fill = Paint(stroke).apply { style = Paint.Style.FILL }
        val cx = left + size / 2
        val cy = top + size / 2

        fun sun(x: Float, y: Float, r: Float) {
            canvas.drawCircle(x, y, r, fill)
            for (i in 0 until 8) {
                val a = Math.toRadians(i * 45.0)
                canvas.drawLine(
                    x + (r * 1.45f * cos(a)).toFloat(), y + (r * 1.45f * sin(a)).toFloat(),
                    x + (r * 1.9f * cos(a)).toFloat(), y + (r * 1.9f * sin(a)).toFloat(), stroke,
                )
            }
        }
        fun cloud(x: Float, y: Float, w: Float) {
            val h = w * 0.55f
            val path = Path().apply {
                addRoundRect(RectF(x, y + h * 0.35f, x + w, y + h), h * 0.35f, h * 0.35f, Path.Direction.CW)
                addCircle(x + w * 0.36f, y + h * 0.38f, h * 0.36f, Path.Direction.CW)
                addCircle(x + w * 0.64f, y + h * 0.3f, h * 0.42f, Path.Direction.CW)
            }
            canvas.drawPath(path, fill)
        }

        when (condition) {
            WeatherCondition.SUNNY -> sun(cx, cy, size * 0.24f)
            WeatherCondition.PARTLY_CLOUDY -> {
                sun(left + size * 0.38f, top + size * 0.36f, size * 0.17f)
                cloud(left + size * 0.22f, top + size * 0.42f, size * 0.76f)
            }
            WeatherCondition.CLOUDY -> cloud(left + size * 0.08f, top + size * 0.24f, size * 0.84f)
            WeatherCondition.RAIN, WeatherCondition.SNOW, WeatherCondition.STORM -> {
                cloud(left + size * 0.08f, top + size * 0.05f, size * 0.84f)
                val y0 = top + size * 0.68f
                for (i in 0..2) {
                    val x = left + size * (0.28f + i * 0.22f)
                    when (condition) {
                        WeatherCondition.RAIN -> canvas.drawLine(x, y0, x - size * 0.06f, y0 + size * 0.22f, stroke)
                        WeatherCondition.SNOW -> canvas.drawCircle(x, y0 + size * 0.12f, size * 0.05f, fill)
                        else -> if (i == 1) {
                            val bolt = Path().apply {
                                moveTo(x + size * 0.04f, y0)
                                lineTo(x - size * 0.08f, y0 + size * 0.16f)
                                lineTo(x + size * 0.02f, y0 + size * 0.16f)
                                lineTo(x - size * 0.06f, y0 + size * 0.32f)
                            }
                            canvas.drawPath(bolt, stroke)
                        }
                    }
                }
            }
        }
    }
}
