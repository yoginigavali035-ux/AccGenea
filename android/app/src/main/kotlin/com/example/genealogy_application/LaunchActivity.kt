package com.example.genealogy_application

import android.app.Activity
import android.content.Intent
import android.os.Bundle
import android.view.View
import android.view.ViewTreeObserver

/**
 * The white launch screen with the logo, shown until Flutter draws its first frame.
 *
 * Android's own splash screen is drawn by the system, and some phones (vivo) turn
 * it black in dark mode whatever colour the theme asks for. This activity's theme
 * is translucent, for which Android draws no splash screen, so this is the only one.
 */
class LaunchActivity : Activity() {
    private var opened = false

    @Suppress("DEPRECATION")
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val view = LaunchView(this)
        setContentView(view)
        // Behind the system bars, like Flutter, so that the logo is in the same place.
        window.decorView.systemUiVisibility = window.decorView.systemUiVisibility or
            View.SYSTEM_UI_FLAG_LAYOUT_STABLE or
            View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN or
            View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
        // Start Flutter only once this screen is drawn: its start-up blocks the main thread.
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
        // Copies the extras too: `flutter run` passes its options in them.
        startActivity(Intent(intent).setClass(this, MainActivity::class.java).setFlags(0))
        overridePendingTransition(0, 0)
    }

    /** MainActivity has drawn and covers this screen. */
    override fun onStop() {
        super.onStop()
        if (opened) finish()
    }
}
