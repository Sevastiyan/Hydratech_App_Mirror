package com.example.flex_sense.plugin.scanner

import android.content.Context
import com.example.flex_sense.core.CoreHandler
import com.example.flex_sense.plugin.event.EventHandler
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.util.logging.Handler

class ScannerPlugin : FlutterPlugin, MethodChannel.MethodCallHandler, BleListenerCallBack {
    private var mContext: Context? = null
    private val methodChannel = "com.tempsense.plugin.scanner.plugin.scanner/temp_sense_scanner_plugin/method"
    private val eventChannel = "com.tempsense.plugin.scanner.plugin.scanner/temp_sense_scanner_plugin/bluetooth_state"

    private val eventHandler = EventHandler()

    private val handler: Handler? = null

    enum class Event(val value: String) {
        BLUETOOTH_STATE("bluetoothState"),
    }


    enum class Method(val value: String) {
        ENABLE_BLE("enableBle"),
        IS_BLE_ENABLE("isBleEnable")
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            Method.ENABLE_BLE.value -> {
                CoreHandler.getInstance(mContext!!).enableBle()
                result.success(true)
            }
            Method.IS_BLE_ENABLE.value -> {
                isBleEnable(result)
                result.success(true)
            }
        }
    }

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        try {
            mContext = binding.applicationContext
            //SET METHODS CHANNEL
            val channel = MethodChannel(binding.binaryMessenger, methodChannel)
            channel.setMethodCallHandler(this)

            //SET EVENT CHANNEL
            val event = EventChannel(binding.binaryMessenger, eventChannel)
            event.setStreamHandler(eventHandler)

            CoreHandler.getInstance(mContext!!).setBleListener(this)

        } catch (ex: Exception) {
            ex.printStackTrace()
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        //
    }


    private fun isBleEnable(result: MethodChannel.Result) {
//        result.success(BleUtils.isBluetoothEnabled())
    }

    override fun onBluetoothOn() {
        val map = HashMap<String, Any>()
        map["state"] = "on"
        eventHandler.send(Event.BLUETOOTH_STATE.value, map)
    }

    override fun onBluetoothOff() {
        val map = HashMap<String, Any>()
        map["state"] = "off"
        eventHandler.send(Event.BLUETOOTH_STATE.value, map)
    }
}