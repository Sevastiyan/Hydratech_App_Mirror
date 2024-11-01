package com.example.flex_sense.core

import android.bluetooth.BluetoothDevice
import com.example.flex_sense.core.handler.DeviceHandler
import com.example.flex_sense.core.model.AccelData
import com.example.flex_sense.core.model.BatteryInfo
import com.example.flex_sense.core.model.DeviceInfo
import com.example.flex_sense.core.model.ErrorCode
import com.example.flex_sense.core.model.GyroData
import com.example.flex_sense.core.model.MagneticData
import com.example.flex_sense.core.model.RollPitchYaw
import com.example.flex_sense.core.model.TimeStamp

interface CoreHandlerCallBack {
     // Connection
     fun onFoundDevice(device: BluetoothDevice)
     fun onConnected(handler: DeviceHandler)
     fun onDisConnected(handler: DeviceHandler)

     // Data response
     fun onDeviceInfoRsp(deviceInfo: DeviceInfo, handler: DeviceHandler)
     fun onTimeStampRsp(timeStamp: TimeStamp, handler: DeviceHandler)
     fun onErrorCodeRsp(errorCode: ErrorCode, handler: DeviceHandler)
     fun onBatteryInfoRsp(batteryInfo: BatteryInfo, handler: DeviceHandler)

     // Streaming data
     fun onAccNotified(accelData: AccelData,  handler: DeviceHandler)
     fun onGyroNotified(gyroData: GyroData, handler: DeviceHandler)
     fun onRollPitchYawNotified(rollPitchYaw: RollPitchYaw, handler: DeviceHandler)
     fun onMagNotified(magneticData: MagneticData, handler: DeviceHandler)
     fun onPressureNotified(handler: DeviceHandler)
}