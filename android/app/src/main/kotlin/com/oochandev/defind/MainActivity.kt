package com.oochandev.defind

import com.google.android.play.core.integrity.IntegrityManagerFactory
import com.google.android.play.core.integrity.IntegrityTokenRequest
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.tasks.await

class MainActivity : FlutterActivity() {

    companion object {
        private const val CHANNEL = "com.oochandev.defind/integrity"
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method == "getIntegrityToken") {
                    val nonce = call.argument<String>("nonce") ?: run {
                        result.error("INVALID_ARGS", "nonce is required", null)
                        return@setMethodCallHandler
                    }
                    CoroutineScope(Dispatchers.IO).launch {
                        try {
                            val manager = IntegrityManagerFactory.create(applicationContext)
                            val request = IntegrityTokenRequest.builder()
                                .setNonce(nonce)
                                .build()
                            val token = manager.requestIntegrityToken(request).await().token()
                            result.success(token)
                        } catch (e: Exception) {
                            result.error("INTEGRITY_ERROR", e.message, null)
                        }
                    }
                } else {
                    result.notImplemented()
                }
            }
    }
}
