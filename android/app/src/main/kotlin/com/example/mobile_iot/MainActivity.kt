package com.example.mobile_iot

import android.content.Intent
import android.os.Bundle
import android.util.Log
import io.flutter.embedding.android.FlutterActivity

class MainActivity: FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Log the intent for debugging
        intent?.data?.let { data ->
            Log.d("MainActivity", "onCreate - Received intent with data: $data")
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        // CRÍTICO: Actualizar el intent para que flutter_appauth lo reciba
        setIntent(intent)

        // Log para debugging
        intent.data?.let { data ->
            Log.d("MainActivity", "onNewIntent - Received intent with data: $data")
        }
    }
}
