package com.qurat.glassform.services

import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.BatteryManager

data class BatteryStatus(val level: Float, val isCharging: Boolean)

/**
 * Reads battery state on demand from the sticky system broadcast. Needs no
 * permission, registers no receiver and never polls.
 */
object BatteryService {
    fun read(context: Context): BatteryStatus {
        val app = context.applicationContext
        val sticky: Intent? = app.registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
        val manager = app.getSystemService(Context.BATTERY_SERVICE) as BatteryManager?
        val level = sticky?.let {
            val raw = it.getIntExtra(BatteryManager.EXTRA_LEVEL, -1)
            val max = it.getIntExtra(BatteryManager.EXTRA_SCALE, -1)
            if (raw >= 0 && max > 0) raw.toFloat() / max else null
        } ?: manager?.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY)
            ?.takeIf { it in 0..100 }?.div(100f) ?: 0f
        val status = sticky?.getIntExtra(BatteryManager.EXTRA_STATUS, -1) ?: -1
        val charging = status == BatteryManager.BATTERY_STATUS_CHARGING ||
            status == BatteryManager.BATTERY_STATUS_FULL ||
            (status == -1 && manager?.isCharging == true)
        return BatteryStatus(level.coerceIn(0f, 1f), charging)
    }
}
