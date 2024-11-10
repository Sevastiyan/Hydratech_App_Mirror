package com.example.flex_sense.plugin.device_core.event

import android.annotation.SuppressLint
import android.bluetooth.BluetoothDevice
import android.content.Context
import android.util.Log
import com.example.flex_sense.core.CoreHandler
import com.example.flex_sense.core.CoreHandlerCallBack
import com.example.flex_sense.core.handler.DeviceHandler
import com.example.flex_sense.core.model.AccelData
import com.example.flex_sense.core.model.BatteryInfo
import com.example.flex_sense.core.model.DeviceInfo
import com.example.flex_sense.core.model.ErrorCode
import com.example.flex_sense.core.model.GyroData
import com.example.flex_sense.core.model.MagneticData
import com.example.flex_sense.core.model.RollPitchYaw
import com.example.flex_sense.core.model.TimeStamp
import com.example.flex_sense.plugin.ChannelNames
import com.example.flex_sense.plugin.device_core.enum.DeviceCoreEvent
import com.example.flex_sense.plugin.device_core.method.DeviceCoreMethodHelper
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

class DeviceCoreEventPlugin : FlutterPlugin,
    MethodChannel.MethodCallHandler, CoreHandlerCallBack {
    companion object {
        val TAG: String = DeviceCoreEventPlugin::class.java.simpleName
    }

    private val eventChannel = ChannelNames.DEVICE_CORE_EVENT_CHANNEL
    private lateinit var mContext: Context
    private val eventHandler = DeviceCoreEventHandler()


    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        //NO IMPLEMENTATION
    }

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        try {
            mContext = binding.applicationContext
            val eventChannel = EventChannel(binding.binaryMessenger, eventChannel)
            eventChannel.setStreamHandler(eventHandler)

            CoreHandler.getInstance(mContext).setListener(this)
        } catch (ex: Exception) {
            ex.printStackTrace()
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        //NO IMPLEMENTATION
    }

    //*************************** DEVICE CALLBACK HANDLER ******************************************

    @SuppressLint("MissingPermission")
    override fun onFoundDevice(device: BluetoothDevice) {
        Log.d(TAG, "onFoundDevice: ${device.name}")

        val map = mapOf(
            "address" to device.address,
            "name" to device.name,
        )

        eventHandler.send(DeviceCoreEventTask(DeviceCoreEvent.ON_DEVICE_FOUND.value, map))
    }

    override fun onConnected(handler: DeviceHandler) {
        val device = DeviceCoreMethodHelper.getInstance(mContext).createDeviceMap(handler)
        eventHandler.send(DeviceCoreEventTask(DeviceCoreEvent.ON_DEVICE_CONNECTED.value, device))
    }

    override fun onDisConnected(handler: DeviceHandler) {
        val device = DeviceCoreMethodHelper.getInstance(mContext).createDeviceMap(handler)
        eventHandler.send(DeviceCoreEventTask(DeviceCoreEvent.ON_DEVICE_DISCONNECTED.value, device))
    }

    override fun onDeviceInfoRsp(deviceInfo: DeviceInfo, handler: DeviceHandler) {
        val map = mapOf(
            "address" to handler.getDevice().getAddress(),
            "fwVersion" to deviceInfo.fwVersion,
            "hwVersion" to deviceInfo.hwVersion,
            "macAddress" to deviceInfo.macAddress,
            "deviceName" to deviceInfo.deviceName,
        )

        eventHandler.send(DeviceCoreEventTask(DeviceCoreEvent.ON_DEVICE_INFO_RSP.value, map))
    }

    override fun onTimeStampRsp(timeStamp: TimeStamp, handler: DeviceHandler) {
        val map = mapOf(
            "address" to handler.getDevice().getAddress(),
            "epoch" to timeStamp.epoch,
        )

        eventHandler.send(DeviceCoreEventTask(DeviceCoreEvent.ON_TIME_STAMP_RSP.value, map))
    }

    override fun onErrorCodeRsp(errorCode: ErrorCode, handler: DeviceHandler) {
        val map = mapOf(
            "address" to handler.getDevice().getAddress(),
            "imuSensor" to errorCode.imuSensor,
            "magSensor" to errorCode.magSensor,
            "batteryMonitor" to errorCode.batteryMonitor,
        )

        eventHandler.send(DeviceCoreEventTask(DeviceCoreEvent.ON_ERROR_CODE_RSP.value, map))
    }

    override fun onBatteryInfoRsp(batteryInfo: BatteryInfo, handler: DeviceHandler) {
        val map = mapOf(
            "address" to handler.getDevice().getAddress(),
            "isCharging" to batteryInfo.isCharging,
            "level" to batteryInfo.level,
            "voltage" to batteryInfo.voltage,
        )

        eventHandler.send(DeviceCoreEventTask(DeviceCoreEvent.ON_BATTERY_INFO_RSP.value, map))
    }

    override fun onAccNotified(accelData: AccelData, handler: DeviceHandler) {
        val map = mapOf(
            "address" to handler.getDevice().getAddress(),
            "x" to accelData.x,
            "y" to accelData.y,
            "z" to accelData.z
        )

        eventHandler.send(DeviceCoreEventTask(DeviceCoreEvent.ON_ACC_NOTIFIED.value, map))
    }

    override fun onGyroNotified(gyroData: GyroData, handler: DeviceHandler) {
        val map = mapOf(
            "address" to handler.getDevice().getAddress(),
            "x" to gyroData.x,
            "y" to gyroData.y,
            "z" to gyroData.z
        )

        eventHandler.send(DeviceCoreEventTask(DeviceCoreEvent.ON_GYRO_NOTIFIED.value, map))
    }

    override fun onRollPitchYawNotified(rollPitchYaw: RollPitchYaw, handler: DeviceHandler) {
        val map = mapOf(
            "address" to handler.getDevice().getAddress(),
            "roll" to rollPitchYaw.roll,
            "pitch" to rollPitchYaw.pitch,
            "yaw" to rollPitchYaw.yaw
        )

        eventHandler.send(DeviceCoreEventTask(DeviceCoreEvent.ON_ROLL_PITCH_YAW_NOTIFIED.value, map))
    }

    override fun onMagNotified(magneticData: MagneticData, handler: DeviceHandler) {
        val map = mapOf(
            "address" to handler.getDevice().getAddress(),
            "x" to magneticData.x,
            "y" to magneticData.y,
            "z" to magneticData.z
        )

        eventHandler.send(DeviceCoreEventTask(DeviceCoreEvent.ON_MAG_NOTIFIED.value, map))
    }

    override fun onPressureNotified(handler: DeviceHandler) {
//        TODO("Not yet implemented")
    }
}