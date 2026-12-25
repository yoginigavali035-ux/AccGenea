package com.example.genealogy_application

import android.content.Context
import android.graphics.BitmapFactory
import android.graphics.BitmapShader
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Matrix
import android.graphics.Paint
import android.graphics.Shader
import android.graphics.Typeface
import android.os.Build
import android.text.Layout
import android.text.StaticLayout
import android.text.TextPaint
import android.view.View
import android.view.WindowInsets

/**
 * Draws exactly what the Flutter splash screen (lib/screens/splash_screen.dart)
 * shows, from the same logo and font files, so that the two look like one screen.
 * Keep the sizes here and there the same.
 */
class LaunchView(context: Context) : View(context) {
    private val dp = resources.displayMetrics.density
    private val logo =
        context.assets.open("flutter_assets/assets/images/accgenea_logo.png")
            .use { BitmapFactory.decodeStream(it) }
    private val logoPaint = Paint(Paint.ANTI_ALIAS_FLAG or Paint.FILTER_BITMAP_FLAG)
    private val linePaint = Paint().apply { color = Color.parseColor("#F5EFE2") }
    // Subpixel: unrounded letter widths, as Flutter lays text out.
    private val textPaint = TextPaint(
        Paint.ANTI_ALIAS_FLAG or Paint.SUBPIXEL_TEXT_FLAG or Paint.LINEAR_TEXT_FLAG,
    ).apply {
        color = Color.parseColor("#064E46")
        textSize = 13.5f * dp * resources.configuration.fontScale
        letterSpacing = 0.2f * dp / textSize
        typeface = taglineFont()
    }
    private var bottomInset = 0

    private fun taglineFont(): Typeface {
        val file = "flutter_assets/assets/fonts/PlusJakartaSans.ttf"
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Typeface.Builder(context.assets, file).setFontVariationSettings("'wght' 600").build()
        } else {
            Typeface.createFromAsset(context.assets, file)
        }
    }

    @Suppress("DEPRECATION")
    override fun onApplyWindowInsets(insets: WindowInsets): WindowInsets {
        bottomInset = insets.systemWindowInsetBottom
        invalidate()
        return insets
    }

    override fun onDraw(canvas: Canvas) {
        canvas.drawColor(Color.WHITE)
        drawLogo(canvas)
        drawTagline(canvas)
    }

    private fun drawLogo(canvas: Canvas) {
        val size = minOf(width * 0.68f, height * 0.5f).coerceIn(120 * dp, 320 * dp)
        // The badge's square inside the file; see AppBrand in lib/core/app_brand.dart.
        val scale = size / 1168f
        val left = (width - size) / 2
        val top = (height - size) / 2
        logoPaint.shader = BitmapShader(logo, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP).apply {
            setLocalMatrix(Matrix().apply {
                setScale(scale, scale)
                postTranslate(left - 33.5f * scale, top - 21f * scale)
            })
        }
        canvas.drawCircle(width / 2f, height / 2f, size / 2, logoPaint)
    }

    private fun drawTagline(canvas: Canvas) {
        val lineBottom = height - bottomInset - 28 * dp
        val lineTop = lineBottom - 2.5f * dp
        canvas.drawRect(width / 2f - 36 * dp, lineTop, width / 2f + 36 * dp, lineBottom, linePaint)

        val text = "Preserving Families. Connecting Generations."
        val maxWidth = (width - 24 * dp).toInt().coerceAtLeast(1)
        val layout = StaticLayout.Builder.obtain(text, 0, text.length, textPaint, maxWidth)
            .setBreakStrategy(Layout.BREAK_STRATEGY_SIMPLE)
            .build()
        val rowHeight = 1.35f * textPaint.textSize
        val font = textPaint.fontMetrics
        val ascent = rowHeight * -font.ascent / (font.descent - font.ascent)
        val textTop = lineTop - 16 * dp - rowHeight * layout.lineCount
        for (i in 0 until layout.lineCount) {
            val row = text.substring(layout.getLineStart(i), layout.getLineEnd(i)).trim()
            canvas.drawText(
                row,
                (width - textPaint.measureText(row)) / 2,
                textTop + rowHeight * i + ascent,
                textPaint,
            )
        }
    }
}
