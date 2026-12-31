package com.aistudio.bizconnect.lait_pro

import android.content.Context
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "lait_pro/legacy_prefs")
            .setMethodCallHandler { call, result ->
                if (call.method != "read") return@setMethodCallHandler result.notImplemented()
                val theme = getSharedPreferences("app_theme_preferences_v3", Context.MODE_PRIVATE)
                val lang = getSharedPreferences("bizconnect_localization_prefs", Context.MODE_PRIVATE)
                val out = mutableMapOf<String, Any>()
                theme.getString("saved_theme_mode", null)?.let { out["theme"] = it }
                if (theme.contains("saved_high_contrast")) out["contrast"] = theme.getBoolean("saved_high_contrast", false)
                lang.getString("selected_lang", null)?.let { out["lang"] = it }
                result.success(out)
            }
    }
}
