package com.qurat.glassform.services

import android.content.Context
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Matrix
import android.media.ExifInterface
import java.io.File
import java.util.UUID

/**
 * Photos the user picked for photo widgets, copied into app-private storage.
 * Only file names are stored in designs.
 */
object PhotoStore {
    /** Unreferenced files younger than this are kept (an unsaved editor draft may use them). */
    private const val GRACE_MS = 60 * 60 * 1000L

    fun directory(context: Context): File =
        File(context.applicationContext.filesDir, "widget_photos").apply { mkdirs() }

    fun file(context: Context, name: String): File? {
        // Names come from the app, but never let one escape the directory.
        if (name.isBlank() || name.contains('/') || name.contains("..")) return null
        return File(directory(context), name).takeIf { it.isFile }
    }

    /** Decodes a photo no larger than needed for [maxSidePx]. */
    fun load(context: Context, name: String, maxSidePx: Int): Bitmap? {
        val file = file(context, name) ?: return null
        val bounds = BitmapFactory.Options().apply { inJustDecodeBounds = true }
        BitmapFactory.decodeFile(file.path, bounds)
        var sample = 1
        while (maxOf(bounds.outWidth, bounds.outHeight) / (sample * 2) >= maxSidePx) sample *= 2
        return BitmapFactory.decodeFile(file.path, BitmapFactory.Options().apply { inSampleSize = sample })
    }

    private const val IMPORT_MAX_SIDE = 1080
    private const val IMPORT_QUALITY = 85

    /**
     * Re-encodes a picked image into the photo directory: downscaled, rotated
     * upright, written as a fresh JPEG. Bitmap.compress writes no EXIF, so GPS
     * location and camera details are dropped. Returns the new file name.
     */
    fun import(context: Context, sourcePath: String): String? {
        val decoded = decodeSampled(File(sourcePath), IMPORT_MAX_SIDE) ?: return null
        val rotation = runCatching {
            when (ExifInterface(sourcePath).getAttributeInt(ExifInterface.TAG_ORIENTATION, ExifInterface.ORIENTATION_NORMAL)) {
                ExifInterface.ORIENTATION_ROTATE_90 -> 90f
                ExifInterface.ORIENTATION_ROTATE_180 -> 180f
                ExifInterface.ORIENTATION_ROTATE_270 -> 270f
                else -> 0f
            }
        }.getOrDefault(0f)
        val scale = minOf(1f, IMPORT_MAX_SIDE.toFloat() / maxOf(decoded.width, decoded.height))
        val matrix = Matrix().apply { postScale(scale, scale); postRotate(rotation) }
        val upright = Bitmap.createBitmap(decoded, 0, 0, decoded.width, decoded.height, matrix, true)
        val name = UUID.randomUUID().toString().replace("-", "") + ".jpg"
        val target = File(directory(context), name)
        target.outputStream().use { upright.compress(Bitmap.CompressFormat.JPEG, IMPORT_QUALITY, it) }
        if (upright !== decoded) upright.recycle()
        decoded.recycle()
        return name
    }

    private fun decodeSampled(file: File, maxSide: Int): Bitmap? {
        val bounds = BitmapFactory.Options().apply { inJustDecodeBounds = true }
        BitmapFactory.decodeFile(file.path, bounds)
        if (bounds.outWidth <= 0) return null
        var sample = 1
        while (maxOf(bounds.outWidth, bounds.outHeight) / (sample * 2) >= maxSide) sample *= 2
        return BitmapFactory.decodeFile(file.path, BitmapFactory.Options().apply { inSampleSize = sample })
    }

    /** Deletes stored photos no saved design references. */
    fun prune(context: Context, referenced: Set<String>, now: Long = System.currentTimeMillis()) {
        directory(context).listFiles()?.forEach { file ->
            if (file.name !in referenced && now - file.lastModified() > GRACE_MS) file.delete()
        }
    }
}
