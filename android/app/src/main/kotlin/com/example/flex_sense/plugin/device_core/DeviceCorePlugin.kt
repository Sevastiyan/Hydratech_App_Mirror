package com.example.flex_sense.plugin.device_core

import android.content.Context
import android.util.Log
import com.example.flex_sense.plugin.ChannelNames
import com.example.flex_sense.plugin.device_core.constant.DeviceCoreMethod
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

class DeviceCorePlugin : FlutterPlugin, MethodChannel.MethodCallHandler {
    private lateinit var mContext: Context
    private val methodChannel = ChannelNames.DEVICE_CORE_METHOD_CHANNEL

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        try {
            mContext = binding.applicationContext
            val channel = MethodChannel(binding.binaryMessenger, methodChannel)
            channel.setMethodCallHandler(this)
        } catch (ex: Exception) {
            ex.printStackTrace()
        }
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        val args = call.arguments<ArrayList<*>>()
        Log.e("TAG", "onMethodCall: ${call.method}")
        when (call.method) {
            DeviceCoreMethod.IS_BLE_ENABLED.value -> {
                // TODO: Implement
            }

            DeviceCoreMethod.HAS_BLE_PERMISSION.value -> {
                // TODO: Implement
            }

            DeviceCoreMethod.START_SCAN.value -> {
                // TODO: Implement
            }

            DeviceCoreMethod.STOP_SCAN.value -> {
                // TODO: Implement
            }

            DeviceCoreMethod.CONNECT.value -> {
                // TODO: Implement
            }

            DeviceCoreMethod.DISCONNECT.value -> {
                // TODO: Implement
            }

            DeviceCoreMethod.RECONNECT.value -> {
                // TODO: Implement
            }

            DeviceCoreMethod.RECONNECT_DEVICES.value -> {
                // TODO: Implement
            }

            DeviceCoreMethod.GET_DEVICE_INFO.value -> {
                // TODO: Implement
//                DeviceCoreHelper.getInstance(mContext).getDevice(args, result)
            }

            DeviceCoreMethod.SET_TIME_STAMP.value -> {
                // TODO: Implement
            }

            DeviceCoreMethod.GET_TIME_STAMP.value -> {
                // TODO: Implement
            }

            DeviceCoreMethod.GET_ERROR_CODE.value -> {
                // TODO: Implement
            }
            DeviceCoreMethod.GET_BATTERY_INFO.value -> {
                // TODO: Implement
            }

            else -> result.notImplemented()
        }
    }


    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {

    }
}