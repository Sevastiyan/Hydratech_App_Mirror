package com.example.flex_sense.plugin.device_core.event

import android.annotation.SuppressLint
import android.bluetooth.BluetoothDevice
import android.content.Context
import android.util.Log
import com.example.flex_sense.core.CoreHandler
import com.example.flex_sense.core.CoreHandlerCallBack
import com.example.flex_sense.core.handler.DeviceHandler
import com.example.flex_sense.core.model.DeviceInfo
import com.example.flex_sense.plugin.device_core.DeviceEventTask
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

class DeviceCoreEventPlugin : FlutterPlugin,
    MethodChannel.MethodCallHandler, CoreHandlerCallBack {
    private val eventChannel = "com.hydratech.flexsense.plugin.event/device_event_plugin/event"

    enum class Event(val value: String) {
        ON_FOUND_DEVICE("onFoundDevice"),
        ON_DEVICE_CONNECTED("onDeviceConnected"),
        ON_DEVICE_DISCONNECTED("onDeviceDisconnected"),

        ON_TEMP_DATA("onCurrentTempUpdated"),
        ON_THERM_LOG("onThermLogUpdated"),
        ON_DEVICE_INFO_UPDATED("onDeviceInfoUpdated")
    }

    private var mContext: Context? = null
    private val eventHandler = DeviceCoreEventHandler()


    //*************************** FLUTTER PLUGIN FUNCTIONS ****************************************
    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        //NO IMPLEMENTATION
    }

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        try {
            mContext = binding.applicationContext
            //SET EVENT CHANNEL
            val eventChannel = EventChannel(binding.binaryMessenger, eventChannel)
            eventChannel.setStreamHandler(eventHandler)

            CoreHandler.getInstance(mContext!!).setListener(this)
        }catch (ex: Exception) {
            ex.printStackTrace()
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        //NO IMPLEMENTATION
    }

    //*************************** DEVICE CALLBACK HANDLER ******************************************

    @SuppressLint("MissingPermission")
    override fun onFoundDevice(device: BluetoothDevice) {
        Log.e("onFoundDevice", "onFoundDevice: ${device.name}")
        val map = mapOf(
            "address" to device.address,
            "name" to device.name,
        )
        eventHandler.send(DeviceEventTask(Event.ON_FOUND_DEVICE.value, map))
    }

    override fun onConnected(handler: DeviceHandler) {
//        val device = TempSenseCoreHelper.getInstance(mContext!!).createDeviceMap(handler)
//        eventHandler.send(PluginTask(Event.ON_DEVICE_CONNECTED.value, device))
    }

    override fun onDisConnected(handler: DeviceHandler) {
//        val device = TempSenseCoreHelper.getInstance(mContext!!).createDeviceMap(handler)
//        eventHandler.send(PluginTask(Event.ON_DEVICE_DISCONNECTED.value, device))
    }

    override fun onTempDataReceived(data: DeviceInfo, handler: DeviceHandler) {
        val map = mapOf(
            "address" to handler.getDevice().getAddress(),
            "data" to createTempListMap(arrayListOf(data)),
        )
        eventHandler.send(DeviceEventTask(Event.ON_TEMP_DATA.value, map))
    }

    override fun onThermLogReceived(data: List<DeviceInfo>, handler: DeviceHandler) {
        val map = mapOf(
            "address" to handler.getDevice().getAddress(),
            "data" to createTempListMap(data),
        )
        eventHandler.send(DeviceEventTask(Event.ON_THERM_LOG.value, map))
    }

    override fun onDeviceInfoUpdated(handler: DeviceHandler) {
        mContext?.let {
//            val deviceInfoMap = TempSenseCoreHelper.getInstance(it).createDeviceMap(handler)
//            eventHandler.send(PluginTask(Event.ON_DEVICE_INFO_UPDATED.value, deviceInfoMap))
        }
    }

    private fun createTempMap(temp: DeviceInfo): Map<String, Any> {
        return mapOf(
//            "time" to temp.time,
//            "value" to temp.value
        )
    }

    private fun createTempListMap(temp: List<DeviceInfo>): List<Map<String, Any>> {
        return temp.map { createTempMap(it) }
    }
}