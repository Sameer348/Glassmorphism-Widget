package com.qurat.glassform.widgets

import org.json.JSONObject
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class WidgetDesignParserTest {
    /** Shape produced by Dart `WidgetConfig.toJson()`; keep in sync with the contract. */
    private val dartJson = """
        {
          "schemaVersion": 1, "id": "abc", "widgetId": "clock_glass_digital",
          "type": "digitalClock", "size": "small", "name": "Glass Digital",
          "glass": {"tint": "#FF8B6CFF", "opacity": 0.22, "blur": 20, "borderEnabled": false,
                    "borderOpacity": 0.3, "borderWidth": 1.5, "cornerRadius": 30,
                    "shadowEnabled": true, "shadowOpacity": 0.18,
                    "gradientEnabled": true, "gradientColor": "#FF38C6F4"},
          "colors": {"text": "#FF000000", "secondaryText": "#B3000000", "accent": "#FFFF5C5C"},
          "typography": {"font": "serif", "weight": "bold", "scale": 1.2},
          "layout": {"alignment": "end", "padding": 12, "iconStyle": "filled", "style": "compact"},
          "options": {"kind": "clock", "timeFormat": "h24", "showSeconds": true, "showDate": false},
          "updatedAt": "2026-11-26T14:33:00.000Z"
        }
    """.trimIndent()

    @Test
    fun parsesEveryRenderedField() {
        val design = WidgetDesignParser.parse(JSONObject(dartJson))!!
        assertEquals("abc", design.id)
        assertEquals("digitalClock", design.type)
        assertEquals(0xFF8B6CFF.toInt(), design.glass.tint)
        assertEquals(0.22f, design.glass.opacity, 1e-6f)
        assertEquals(false, design.glass.borderEnabled)
        assertEquals(30f, design.glass.cornerRadius, 1e-6f)
        assertTrue(design.glass.gradientEnabled)
        assertEquals(0xB3000000.toInt(), design.colors.secondaryText)
        assertEquals(WidgetFont.SERIF, design.typography.font)
        assertEquals(FontWeight.BOLD, design.typography.weight)
        assertEquals(Alignment.END, design.layout.alignment)
        assertEquals(LayoutStyle.COMPACT, design.layout.style)
        assertEquals(TimeFormat.H24, design.clock.timeFormat)
        assertTrue(design.clock.showSeconds)
        assertEquals(false, design.clock.showDate)
    }

    @Test
    fun missingFieldsUseDartDefaults() {
        val design = WidgetDesignParser.parse(
            JSONObject("""{"schemaVersion":1,"id":"x","type":"battery","options":{"kind":"battery"}}"""),
        )!!
        assertEquals(GlassStyle(), design.glass)
        assertEquals(WidgetColors(), design.colors)
        assertEquals(BatteryOptions(), design.battery)
    }

    @Test
    fun rejectsNewerOrInvalidSchemas() {
        assertNull(WidgetDesignParser.parse(JSONObject("""{"schemaVersion":2,"id":"x","type":"battery"}""")))
        assertNull(WidgetDesignParser.parse(JSONObject("""{"id":"x","type":"battery"}""")))
        assertNull(WidgetDesignParser.parse(JSONObject("""{"schemaVersion":1,"type":"battery"}""")))
    }

    @Test
    fun clampsOutOfRangeValuesAndIgnoresBadColors() {
        val design = WidgetDesignParser.parse(
            JSONObject(
                """{"schemaVersion":1,"id":"x","type":"battery",
                   "glass":{"opacity":7,"tint":"red","cornerRadius":-4},
                   "typography":{"weight":"ultra"}}""",
            ),
        )!!
        assertEquals(1f, design.glass.opacity, 0f)
        assertEquals(GlassStyle().tint, design.glass.tint)
        assertEquals(0f, design.glass.cornerRadius, 0f)
        assertEquals(FontWeight.REGULAR, design.typography.weight)
    }

    @Test
    fun parsesDocumentsAndSkipsBadEntries() {
        val document = """{"schemaVersion":1,"designs":{"abc":$dartJson,"bad":{"schemaVersion":9},"junk":3}}"""
        assertEquals(setOf("abc"), WidgetDesignParser.parseDocument(document).keys)
        assertTrue(WidgetDesignParser.parseDocument("not json").isEmpty())
        assertTrue(WidgetDesignParser.parseDocument(null).isEmpty())
    }

    @Test
    fun parsesColors() {
        assertEquals(0xFFFF0000.toInt(), WidgetDesignParser.parseColor("#FF0000"))
        assertEquals(0x80112233.toInt(), WidgetDesignParser.parseColor("#80112233"))
        assertNull(WidgetDesignParser.parseColor("#12"))
        assertNull(WidgetDesignParser.parseColor("FF0000"))
    }

    @Test
    fun kindsAcceptMatchingTypes() {
        val clock = WidgetDesign(id = "a", widgetId = "w", type = "clock", name = "n")
        assertTrue(WidgetKind.DIGITAL_CLOCK.accepts(clock))
        assertEquals(false, WidgetKind.BATTERY.accepts(clock))
        WidgetKind.entries.forEach { assertTrue(it.accepts(it.defaultDesign)) }
    }
}
