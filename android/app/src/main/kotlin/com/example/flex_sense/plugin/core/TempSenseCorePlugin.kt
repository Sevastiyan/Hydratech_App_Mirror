package com.example.flex_sense.plugin.core

import android.content.Context
import android.util.Log
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

class TempSenseCorePlugin : FlutterPlugin, MethodChannel.MethodCallHandler {
    private var mContext: Context? = null

    private val methodChannel = "com.tempsense.plugin.core.plugin.core/temp_sense_core_plugin/method"

    enum class Method(val value: String) {
        GET_DEVICE_INFO("getDeviceInfo"),

        IS_ENABLE_BLUETOOTH("isEnableBle"),
        START_SCAN("startScan"),
        STOP_SCAN("stopScan"),
        CONNECT("connect"),
        RECONNECT("reConnect"),
        DISCONNECT("disconnect"),

        //======= SET ==============
        SET_EPOCH_TIME("setThermEpochTime"),
        SET_THERM_THRES("setThermThreshold"),
        SET_MEASURE_INTERVAL("setMeasurementInterval"),


        //======= GET ==============
        GET_THERM_LOG("getThermLog"),
        GET_BAT_LEVEL("getBatteryLevel"),
        GET_CUR_TEMP("getCurrentTemp"),

        //======= TEST ==============
        TEST("test")
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        val ctx = mContext ?: return
        val args = call.arguments<ArrayList<*>>()
        Log.e("TAG", "onMethodCall: ${call.method}")
        when (call.method) {
            Method.GET_DEVICE_INFO.value -> {
                TempSenseCoreHelper.getInstance(ctx).getDevice(args, result)

            }
            Method.TEST.value -> {
                TempSenseCoreHelper.getInstance(ctx).test(args, result)
            }

            Method.IS_ENABLE_BLUETOOTH.value -> {
                TempSenseCoreHelper.getInstance(ctx).isEnableBle(args, result)
            }

            Method.RECONNECT.value -> {
                TempSenseCoreHelper.getInstance(ctx).reconnect(args, result)
            }

            Method.START_SCAN.value -> {
                TempSenseCoreHelper.getInstance(ctx).startScan(args, result)
            }

            Method.STOP_SCAN.value -> {
                TempSenseCoreHelper.getInstance(ctx).stopScan(args, result)
            }

            Method.CONNECT.value -> {
                TempSenseCoreHelper.getInstance(ctx).connect(args, result)
            }

            Method.DISCONNECT.value -> {
                TempSenseCoreHelper.getInstance(ctx).requestToDisconnect(args, result)
            }

            Method.SET_EPOCH_TIME.value -> {
                TempSenseCoreHelper.getInstance(ctx).setEpochTime(args, result)
            }

            Method.SET_THERM_THRES.value -> {
                TempSenseCoreHelper.getInstance(ctx).setThermThreshold(args, result)
            }

            Method.SET_MEASURE_INTERVAL.value -> {
                TempSenseCoreHelper.getInstance(ctx).setMeasurementInterval(args, result)
            }

            Method.GET_THERM_LOG.value -> {
               TempSenseCoreHelper.getInstance(ctx).getThermLog(args, result)
            }

            Method.GET_BAT_LEVEL.value -> {
               TempSenseCoreHelper.getInstance(ctx).getBatteryLevel(args, result)
            }

            Method.GET_CUR_TEMP.value -> {
               TempSenseCoreHelper.getInstance(ctx).getCurrentTemp(args, result)
            }
            
            else -> result.notImplemented()
        }
    }

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        try {
            mContext = binding.applicationContext
            //SET METHODS CHANNEL
            val channel = MethodChannel(binding.binaryMessenger, methodChannel)
            channel.setMethodCallHandler(this)
        } catch (ex: Exception) {
            ex.printStackTrace()
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        mContext = binding.applicationContext
    }
}