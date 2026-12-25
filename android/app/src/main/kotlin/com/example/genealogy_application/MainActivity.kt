package com.example.genealogy_application

import android.graphics.Color
import android.os.Build
import android.os.Bundle
import android.view.View
import io.flutter.embedding.android.FlutterActivity

class MainActivity : FlutterActivity() {
    @Suppress("DEPRECATION")
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Flutter starts with a grey status bar; keep it as on the launch screen
        // until the app sets its own style.
        window.statusBarColor = Color.TRANSPARENT
        window.decorView.systemUiVisibility =
            window.decorView.systemUiVisibility or View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR
    }

    /**
     * On Android 12+ this activity starts translucent (see values-v31/styles.xml), so
     * LaunchActivity stays visible behind it however long Flutter takes to start; otherwise
     * Android shows black after 5 seconds. Once Flutter is on screen it becomes opaque,
     * which also lets LaunchActivity finish.
     */
    override fun onFlutterUiDisplayed() {
        super.onFlutterUiDisplayed()
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            // The window itself is drawn just after this call; wait until it covers the screen.
            window.decorView.postDelayed({ if (!isDestroyed) setTranslucent(false) }, 300)
        }
    }
}
