package io.github.ccch1mneyyy.dsh_app.phone.a11y

import android.graphics.Bitmap
import android.graphics.Color

/** Luminance grid the phone's visual-change triggers compare. Not recognition or evidence of a safe page. */
internal object ScreenChangeGrid {
    const val WIDTH = 64
    const val HEIGHT = 36

    fun grid(bitmap: Bitmap): ByteArray = ByteArray(WIDTH * HEIGHT) { index ->
        val x = (index % WIDTH * bitmap.width / WIDTH).coerceAtMost(bitmap.width - 1)
        val y = (index / WIDTH * bitmap.height / HEIGHT).coerceAtMost(bitmap.height - 1)
        val c = bitmap.getPixel(x, y)
        ((77 * Color.red(c) + 150 * Color.green(c) + 29 * Color.blue(c)) shr 8).toByte()
    }
}
