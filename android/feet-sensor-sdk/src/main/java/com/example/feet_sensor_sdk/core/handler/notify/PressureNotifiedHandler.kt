package com.example.feet_sensor_sdk.core.handler.notify

import com.example.feet_sensor_sdk.core.handler.DeviceHandler

object PressureNotifiedHandler {
    fun handle(data: ByteArray, handler: DeviceHandler) {
        try {
//            handler.callBack.onDeviceInfoUpdated(handler)
        }catch (e: Exception) {
            e.printStackTrace()
        }
    }
}