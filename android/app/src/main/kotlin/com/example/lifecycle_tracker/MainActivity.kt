package com.example.lifecycle_tracker

import android.os.Bundle
import android.util.Log
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

class MainActivity : FlutterActivity() {

    private val tag = "LifeCycle"
    private val channel = "com.example.lifecycle_tracker/lifecycle"
    private var methodChannel: MethodChannel? = null
    private val eventHistory = mutableListOf<Map<String, String>>()

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        methodChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channel)
        methodChannel?.setMethodCallHandler { call, result ->
            if (call.method == "getInitialEvents") {
                result.success(eventHistory)
            } else {
                result.notImplemented()
            }
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        Log.d(tag, "onCreate")
        recordAndSendEvent("onCreate")
    }

    override fun onStart() {
        super.onStart()
        Log.d(tag, "onStart")
        recordAndSendEvent("onStart")
    }

    override fun onResume() {
        super.onResume()
        Log.d(tag, "onResume")
        recordAndSendEvent("onResume")
    }

    override fun onPause() {
        super.onPause()
        Log.d(tag, "onPause")
        recordAndSendEvent("onPause")
    }

    override fun onStop() {
        super.onStop()
        Log.d(tag, "onStop")
        recordAndSendEvent("onStop")
    }

    override fun onRestart() {
        super.onRestart()
        Log.d(tag, "onRestart")
        recordAndSendEvent("onRestart")
    }

    override fun onDestroy() {
        super.onDestroy()
        Log.d(tag, "onDestroy")
        recordAndSendEvent("onDestroy")
    }

    private fun recordAndSendEvent(event: String) {
        val timestamp = SimpleDateFormat("HH:mm:ss.SSS", Locale.getDefault()).format(Date())
        val data = mapOf("event" to event, "timestamp" to timestamp)
        eventHistory.add(data)
        methodChannel?.invokeMethod("onLifecycleEvent", data)
    }
}
