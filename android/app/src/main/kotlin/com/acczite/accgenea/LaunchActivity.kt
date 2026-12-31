package com.acczite.accgenea

import android.app.Activity
import android.content.Intent
import android.graphics.Color
import android.graphics.drawable.ColorDrawable
import android.os.Build
import android.os.Bundle
import android.view.View
import android.view.ViewTreeObserver

/**
 * Draws the warm-ivory launch screen with the centered VanshVaat logo before
 * MainActivity starts Flutter. On Android 12+, LaunchScreenTheme sets
 * windowIsTranslucent=true so OEM dark-mode system splash screens cannot force
 * a black background or giant circular crop over our splash.
 */
class LaunchActivity : Activity() {
    private var opened = false

    @Suppress("DEPRECATION")
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val ivory = Color.parseColor("#FDF8F0")
        window.setBackgroundDrawable(ColorDrawable(ivory))
        window.statusBarColor = Color.TRANSPARENT
        window.navigationBarColor = ivory
        val view = LaunchView(this)
        setContentView(view)
        var vis = window.decorView.systemUiVisibility or
            View.SYSTEM_UI_FLAG_LAYOUT_STABLE or
            View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN or
            View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION or
            View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            vis = vis or View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR
        }
        window.decorView.systemUiVisibility = vis
        view.viewTreeObserver.addOnPreDrawListener(object : ViewTreeObserver.OnPreDrawListener {
            override fun onPreDraw(): Boolean {
                view.viewTreeObserver.removeOnPreDrawListener(this)
                view.post { openApp() }
                return true
            }
        })
    }

    private fun openApp() {
        if (opened || isFinishing) return
        opened = true
        startActivity(Intent(intent).setClass(this, MainActivity::class.java).setFlags(0))
        overridePendingTransition(0, 0)
    }

    override fun onStop() {
        super.onStop()
        if (opened) finish()
    }
}
