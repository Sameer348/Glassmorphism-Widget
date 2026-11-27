package com.qurat.glassform.widgets

import android.graphics.Typeface
import android.os.Build
import com.qurat.glassform.R

/** Maps generic fonts to platform typefaces; no font files are bundled. */
object WidgetTypefaces {
    fun typeface(typography: Typography): Typeface {
        val family = when (typography.font) {
            WidgetFont.SYSTEM -> Typeface.SANS_SERIF
            WidgetFont.SERIF -> Typeface.SERIF
            WidgetFont.MONO -> Typeface.MONOSPACE
        }
        val weight = when (typography.weight) {
            FontWeight.LIGHT -> 300
            FontWeight.REGULAR -> 400
            FontWeight.MEDIUM -> 500
            FontWeight.BOLD -> 700
        }
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            Typeface.create(family, weight, false)
        } else {
            Typeface.create(family, if (weight >= 600) Typeface.BOLD else Typeface.NORMAL)
        }
    }

    /**
     * Layout holding a single TextClock in the right font. RemoteViews cannot
     * change a TextClock's typeface, so each supported face has a layout.
     */
    fun textClockLayout(typography: Typography): Int = when (typography.font) {
        WidgetFont.SYSTEM -> when (typography.weight) {
            FontWeight.LIGHT -> R.layout.text_clock_sans_light
            FontWeight.REGULAR -> R.layout.text_clock_sans
            FontWeight.MEDIUM -> R.layout.text_clock_sans_medium
            FontWeight.BOLD -> R.layout.text_clock_sans_bold
        }
        WidgetFont.SERIF -> if (typography.weight >= FontWeight.MEDIUM) {
            R.layout.text_clock_serif_bold
        } else {
            R.layout.text_clock_serif
        }
        WidgetFont.MONO -> if (typography.weight >= FontWeight.MEDIUM) {
            R.layout.text_clock_mono_bold
        } else {
            R.layout.text_clock_mono
        }
    }
}
