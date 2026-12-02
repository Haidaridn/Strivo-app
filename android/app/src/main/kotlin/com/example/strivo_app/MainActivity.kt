package com.example.strivo_app

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "strivo/storage")
            .setMethodCallHandler { call, result ->
                val prefs = getSharedPreferences("strivo", MODE_PRIVATE)
                val key = call.argument<String>("key")
                if (key == null) { result.error("invalid_key", "Missing key", null); return@setMethodCallHandler }
                when (call.method) {
                    "read" -> result.success(prefs.getString(key, null))
                    "write" -> {
                        val value = call.argument<String>("value")
                        if (value == null) result.error("invalid_value", "Missing value", null)
                        else {
                            prefs.edit().putString(key, value).apply()
                            result.success(null)
                        }
                    }
                    else -> result.notImplemented()
                }
            }
    }
}
