package com.acczite.accgenea

import android.content.Context
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.Rect
import android.graphics.RectF
import android.graphics.Typeface
import android.text.TextPaint
import android.view.View

/**
 * Renders the language-aware warm-ivory splash layout matching
 * lib/screens/splash_screen.dart from the saved `preferred_locale` in
 * SharedPreferences so cold-start native launch matches Flutter seamlessly.
 */
class LaunchView(context: Context) : View(context) {
    private val dp = resources.displayMetrics.density
    private val bgColor = Color.parseColor("#FEF8F1")
    private val goldColor = Color.parseColor("#D8AE55")

    private val langCode: String = run {
        val prefs = context.getSharedPreferences(
            "FlutterSharedPreferences",
            Context.MODE_PRIVATE,
        )
        (prefs.getString("flutter.preferred_locale", "en") ?: "en")
            .trim()
            .lowercase()
    }

    private val isDevanagari: Boolean =
        langCode in setOf("mr", "hi", "sa", "ne", "kok", "mai", "doi", "brx")

    private val localizedAppName: String = mapOf(
        "en" to "Vanshwat",
        "mr" to "वंशवाट",
        "hi" to "वंशवाट",
        "kn" to "ವಂಶವಾಟ",
        "gu" to "વંશવાટ",
        "bn" to "বংশবাট",
        "ta" to "வம்சவாட்",
        "te" to "వంశవాట్",
        "ml" to "വംശവാട്",
        "pa" to "ਵੰਸ਼ਵਾਟ",
        "or" to "ବଂଶବାଟ",
        "as" to "বংশবাট",
        "ur" to "ونش واٹ",
        "sa" to "वंशवाट",
        "ne" to "वंशवाट",
        "kok" to "वंशवाट",
        "sd" to "ونشواٽ",
        "ks" to "ونش واٹ",
        "mai" to "वंशवाट",
        "doi" to "वंशवाट",
        "brx" to "वंशवाट",
        "sat" to "ᱣᱟᱱᱥᱣᱟᱴ",
        "mni" to "ꯚꯟꯁꯋꯥꯠ",
    )[langCode] ?: "Vanshwat"

    private val logo: Bitmap? = loadLogoBitmap()

    private val logoPaint = Paint(Paint.ANTI_ALIAS_FLAG or Paint.FILTER_BITMAP_FLAG)
    private val goldPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = goldColor }
    private val textPaint = TextPaint(Paint.ANTI_ALIAS_FLAG).apply {
        color = Color.parseColor("#064E46")
        typeface = Typeface.DEFAULT_BOLD
        textAlign = Paint.Align.CENTER
    }

    private fun loadLogoBitmap(): Bitmap? {
        val primary = if (isDevanagari) {
            "flutter_assets/assets/images/branding/vanshwat_logo_master.png"
        } else {
            "flutter_assets/assets/images/branding/vanshwat_tree_emblem.png"
        }
        return try {
            context.assets.open(primary).use { BitmapFactory.decodeStream(it) }
        } catch (_: Exception) {
            try {
                context.assets.open("flutter_assets/assets/images/branding/vanshwat_tree_emblem.png")
                    .use { BitmapFactory.decodeStream(it) }
            } catch (_: Exception) {
                null
            }
        }
    }

    override fun onDraw(canvas: Canvas) {
        canvas.drawColor(bgColor)
        val bmp = logo ?: return
        if (width <= 0 || height <= 0) return

        val boxMax = if (isDevanagari) {
            minOf(width * 0.62f, height * 0.44f).coerceIn(150 * dp, 280 * dp)
        } else {
            minOf(width * 0.64f, height * 0.36f).coerceIn(150 * dp, 260 * dp)
        }
        val aspect = bmp.width.toFloat() / bmp.height.toFloat().coerceAtLeast(1f)
        val drawW = if (aspect >= 1f) boxMax else boxMax * aspect
        val drawH = if (aspect >= 1f) boxMax / aspect else boxMax

        if (isDevanagari) {
            val top = (height - drawH) / 2f
            val left = (width - drawW) / 2f
            canvas.drawBitmap(
                bmp,
                Rect(0, 0, bmp.width, bmp.height),
                RectF(left, top, left + drawW, top + drawH),
                logoPaint,
            )
            return
        }

        textPaint.textSize = 28f * dp * resources.configuration.fontScale
        val totalH = drawH + 18 * dp + textPaint.textSize + 10 * dp
        val startY = (height - totalH) / 2f
        val left = (width - drawW) / 2f
        canvas.drawBitmap(
            bmp,
            Rect(0, 0, bmp.width, bmp.height),
            RectF(left, startY, left + drawW, startY + drawH),
            logoPaint,
        )
        val textBaseline = startY + drawH + 18 * dp - textPaint.ascent()
        canvas.drawText(localizedAppName, width / 2f, textBaseline, textPaint)
        val barTop = textBaseline + textPaint.descent() + 8 * dp
        canvas.drawRoundRect(
            width / 2f - 28 * dp,
            barTop,
            width / 2f + 28 * dp,
            barTop + 3 * dp,
            2 * dp,
            2 * dp,
            goldPaint,
        )
    }
}
