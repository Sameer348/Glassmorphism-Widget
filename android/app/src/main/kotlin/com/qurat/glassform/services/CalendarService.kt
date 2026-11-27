package com.qurat.glassform.services

import android.Manifest
import android.content.ContentUris
import android.content.Context
import android.content.pm.PackageManager
import android.provider.CalendarContract

data class CalendarEvent(
    val title: String,
    val begin: Long,
    val end: Long,
    val allDay: Boolean,
    val color: Int?,
)

/**
 * Reads upcoming events on the device for calendar widgets. Requires the
 * READ_CALENDAR permission, which the user grants explicitly from the editor.
 * Events are only used to draw the widget; nothing is stored or sent.
 */
object CalendarService {
    private const val WINDOW_MS = 7L * 24 * 60 * 60 * 1000

    fun hasAccess(context: Context): Boolean =
        context.checkSelfPermission(Manifest.permission.READ_CALENDAR) ==
            PackageManager.PERMISSION_GRANTED

    /** Next events that haven't ended, across all visible calendars. */
    fun upcoming(context: Context, limit: Int, now: Long = System.currentTimeMillis()): List<CalendarEvent> {
        if (!hasAccess(context) || limit <= 0) return emptyList()
        // The Instances table expands recurring events into occurrences.
        val uri = CalendarContract.Instances.CONTENT_URI.buildUpon().also {
            ContentUris.appendId(it, now)
            ContentUris.appendId(it, now + WINDOW_MS)
        }.build()
        val projection = arrayOf(
            CalendarContract.Instances.TITLE,
            CalendarContract.Instances.BEGIN,
            CalendarContract.Instances.END,
            CalendarContract.Instances.ALL_DAY,
            CalendarContract.Instances.DISPLAY_COLOR,
        )
        val events = mutableListOf<CalendarEvent>()
        runCatching {
            context.contentResolver.query(
                uri,
                projection,
                "${CalendarContract.Instances.VISIBLE} = 1",
                null,
                "${CalendarContract.Instances.BEGIN} ASC",
            )?.use { cursor ->
                while (cursor.moveToNext() && events.size < limit) {
                    val end = cursor.getLong(2)
                    if (end <= now) continue
                    events += CalendarEvent(
                        title = cursor.getString(0)?.takeIf { it.isNotBlank() } ?: "—",
                        begin = cursor.getLong(1),
                        end = end,
                        allDay = cursor.getInt(3) == 1,
                        color = if (cursor.isNull(4)) null else cursor.getInt(4),
                    )
                }
            }
        }
        return events
    }
}
