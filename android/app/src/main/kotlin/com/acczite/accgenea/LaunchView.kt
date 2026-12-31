package com.acczite.accgenea

import android.content.Context
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.Rect
import android.graphics.RectF
import android.view.View

/**
 * Renders the exact warm-ivory VanshVaat splash layout matching
 * lib/screens/splash_screen.dart so native launch and Flutter look like one
 * continuous screen.
 */
class LaunchView(context: Context) : View(context) {
    private val dp = resources.displayMetrics.density
    private val bgColor = Color.parseColor("#FDF8F0")
    private val logo =
        context.assets.open("flutter_assets/assets/images/vanshvaat_logo.png")
            .use { BitmapFactory.decodeStream(it) }
    private val logoPaint = Paint(Paint.ANTI_ALIAS_FLAG or Paint.FILTER_BITMAP_FLAG)

    override fun onDraw(canvas: Canvas) {
        canvas.drawColor(bgColor)
        if (logo == null || width <= 0 || height <= 0) return
        val size = minOf(width * 0.62f, height * 0.44f).coerceIn(150 * dp, 280 * dp)
        val left = (width - size) / 2f
        val top = (height - size) / 2f
        val src = Rect(0, 0, logo.width, logo.height)
        val dst = RectF(left, top, left + size, top + size)
        canvas.drawBitmap(logo, src, dst, logoPaint)
    }
}
