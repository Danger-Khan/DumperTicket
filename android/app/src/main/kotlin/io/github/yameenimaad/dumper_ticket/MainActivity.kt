// Author::ImaadUllahKhanYameen
package io.github.yameenimaad.dumper_ticket

import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

// A fragment activity is needed by the fingerprint prompt.
class MainActivity : FlutterFragmentActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "dumper/widget").setMethodCallHandler { call, result ->
            when (call.method) {
                "save" -> result.success(InfoWidget.save(applicationContext, call.arguments as? String))
                "pin" -> result.success(InfoWidget.pin(this))
                else -> result.notImplemented()
            }
        }
    }
}
