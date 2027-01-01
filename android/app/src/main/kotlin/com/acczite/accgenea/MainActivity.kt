package com.acczite.accgenea

import android.content.ComponentName
import android.content.pm.PackageManager
import android.graphics.Color
import android.os.Build
import android.os.Bundle
import android.view.View
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    companion object {
        private const val LAUNCHER_CHANNEL = "com.acczite.accgenea/launcher_branding"
        private const val DEFAULT_ENABLED_ALIAS = "LaunchAliasDeva"

        private val ALL_ALIASES = listOf(
            "LaunchAliasDeva",
            "LaunchAliasEn",
            "LaunchAliasKn",
            "LaunchAliasGu",
            "LaunchAliasBn",
            "LaunchAliasTa",
            "LaunchAliasTe",
            "LaunchAliasMl",
            "LaunchAliasPa",
            "LaunchAliasOr",
            "LaunchAliasUr",
            "LaunchAliasSd",
            "LaunchAliasSat",
            "LaunchAliasMni",
        )

        private val CODE_TO_ALIAS = mapOf(
            "mr" to "LaunchAliasDeva",
            "hi" to "LaunchAliasDeva",
            "sa" to "LaunchAliasDeva",
            "ne" to "LaunchAliasDeva",
            "kok" to "LaunchAliasDeva",
            "mai" to "LaunchAliasDeva",
            "doi" to "LaunchAliasDeva",
            "brx" to "LaunchAliasDeva",
            "en" to "LaunchAliasEn",
            "kn" to "LaunchAliasKn",
            "gu" to "LaunchAliasGu",
            "bn" to "LaunchAliasBn",
            "as" to "LaunchAliasBn",
            "ta" to "LaunchAliasTa",
            "te" to "LaunchAliasTe",
            "ml" to "LaunchAliasMl",
            "pa" to "LaunchAliasPa",
            "or" to "LaunchAliasOr",
            "ur" to "LaunchAliasUr",
            "ks" to "LaunchAliasUr",
            "sd" to "LaunchAliasSd",
            "sat" to "LaunchAliasSat",
            "mni" to "LaunchAliasMni",
        )
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, LAUNCHER_CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method == "setLanguage") {
                    val code = call.argument<String>("code") ?: "en"
                    applyLauncherAlias(code)
                    result.success(null)
                } else {
                    result.notImplemented()
                }
            }
    }

    private fun isAliasActive(
        pm: PackageManager,
        component: ComponentName,
        suffix: String,
    ): Boolean {
        val state = pm.getComponentEnabledSetting(component)
        if (state == PackageManager.COMPONENT_ENABLED_STATE_ENABLED) {
            return true
        }
        return suffix == DEFAULT_ENABLED_ALIAS &&
            state == PackageManager.COMPONENT_ENABLED_STATE_DEFAULT
    }

    private fun applyLauncherAlias(languageCode: String) {
        val targetSuffix = CODE_TO_ALIAS[languageCode] ?: "LaunchAliasEn"
        val pm = applicationContext.packageManager
        val pkg = applicationContext.packageName
        val targetComponent = ComponentName(pkg, "$pkg.$targetSuffix")

        if (isAliasActive(pm, targetComponent, targetSuffix)) {
            return
        }

        // Enable the new launcher alias before disabling the previously active
        // one so the app always retains an active MAIN/LAUNCHER entry.
        pm.setComponentEnabledSetting(
            targetComponent,
            PackageManager.COMPONENT_ENABLED_STATE_ENABLED,
            PackageManager.DONT_KILL_APP,
        )

        for (suffix in ALL_ALIASES) {
            if (suffix == targetSuffix) continue
            val other = ComponentName(pkg, "$pkg.$suffix")
            if (isAliasActive(pm, other, suffix)) {
                pm.setComponentEnabledSetting(
                    other,
                    PackageManager.COMPONENT_ENABLED_STATE_DISABLED,
                    PackageManager.DONT_KILL_APP,
                )
            }
        }
    }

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
