package com.ashiq.tasbih

import android.content.Intent
import android.os.Bundle
import android.view.WindowManager
import com.ashiq.tasbih.widget.HomeWidgetChannel
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var homeWidgets: HomeWidgetChannel? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // A restored activity has already handled its intent.
        if (savedInstanceState == null) homeWidgets?.open(intent)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        homeWidgets?.open(intent)
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        homeWidgets?.close()
        homeWidgets = null
        super.cleanUpFlutterEngine(flutterEngine)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        homeWidgets = HomeWidgetChannel(applicationContext, flutterEngine.dartExecutor.binaryMessenger)
        // Used by lib/core/device/screen_awake.dart.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.ashiq.tasbih/screen")
            .setMethodCallHandler { call, result ->
                if (call.method != "setAwake") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                if (call.arguments == true) {
                    window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                } else {
                    window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                }
                result.success(null)
            }
    }
}
