package com.example.flex_sense.plugin.device_core.method

import android.content.Context
import android.util.Log
import com.example.flex_sense.plugin.ChannelNames
import com.example.flex_sense.plugin.device_core.enum.MethodEnum
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

class DeviceCoreMethodPlugin : FlutterPlugin, MethodChannel.MethodCallHandler {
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
            MethodEnum.IS_BLE_ENABLED.value -> {
                DeviceCoreMethodHelper.getInstance(mContext).isBleEnabled(args, result)
            }

            MethodEnum.HAS_BLE_PERMISSION.value -> {
                // TODO: Implement
            }

            MethodEnum.START_SCAN.value -> {
                DeviceCoreMethodHelper.getInstance(mContext).startScan(args, result)
            }

            MethodEnum.STOP_SCAN.value -> {
                DeviceCoreMethodHelper.getInstance(mContext).stopScan(args, result)
            }

            MethodEnum.CONNECT.value -> {
                DeviceCoreMethodHelper.getInstance(mContext).connect(args, result)
            }

            MethodEnum.DISCONNECT.value -> {
                DeviceCoreMethodHelper.getInstance(mContext).disconnect(args, result)
            }

            MethodEnum.RECONNECT.value -> {
                DeviceCoreMethodHelper.getInstance(mContext).reconnect(args, result)
            }

            MethodEnum.RECONNECT_DEVICES.value -> {
                // TODO: Implement
            }

            MethodEnum.GET_DEVICE_INFO.value -> {
                DeviceCoreMethodHelper.getInstance(mContext).getDeviceInfo(args, result)
            }

            MethodEnum.SET_TIME_STAMP.value -> {
                DeviceCoreMethodHelper.getInstance(mContext).setTimeStamp(args, result)
            }

            MethodEnum.GET_TIME_STAMP.value -> {
                DeviceCoreMethodHelper.getInstance(mContext).getTimeStamp(args, result)
            }

            MethodEnum.GET_ERROR_CODE.value -> {
                DeviceCoreMethodHelper.getInstance(mContext).getErrorCode(args, result)
            }
            MethodEnum.GET_BATTERY_INFO.value -> {
                DeviceCoreMethodHelper.getInstance(mContext).getBatteryInfo(args, result)
            }

            else -> result.notImplemented()
        }
    }


    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {

    }
}