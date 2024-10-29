package com.example.flex_sense.core.handler.response

import com.example.flex_sense.core.handler.DeviceHandler

object BatteryInfoRspHandler {
    fun handle(data: ByteArray, handler: DeviceHandler) {
        try {
            val battery = data[0].toUByte().toInt()
            val device = handler.getDevice()
            device.batteryLevel = battery

//            handler.callBack.onDeviceInfoUpdated(handler)
        }catch (e: Exception) {
            e.printStackTrace()
        }
    }
}