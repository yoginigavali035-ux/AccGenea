package com.acczite.accgenea

import android.graphics.Color
import android.os.Build
import android.os.Bundle
import android.view.View
import io.flutter.embedding.android.FlutterActivity

class MainActivity : FlutterActivity() {
    @Suppress("DEPRECATION")
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        window.statusBarColor = Color.TRANSPARENT
        window.navigationBarColor = Color.parseColor("#FDF8F0")
        var vis = window.decorView.systemUiVisibility or
            View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            vis = vis or View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR
        }
        window.decorView.systemUiVisibility = vis
    }

    /**
     * On Android 12+, LaunchTheme starts translucent so LaunchActivity remains
     * seamlessly visible until Flutter paints its matching warm-ivory frame.
     */
    override fun onFlutterUiDisplayed() {
        super.onFlutterUiDisplayed()
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            window.decorView.postDelayed({ if (!isDestroyed) setTranslucent(false) }, 120)
        }
    }
}
