package com.example.flex_sense.core.handler.response

import com.example.flex_sense.core.handler.DeviceHandler
import com.example.flex_sense.core.model.BatteryInfo
import java.nio.ByteBuffer
import java.nio.ByteOrder

object BatteryInfoRspHandler {
    fun handle(data: ByteArray, handler: DeviceHandler) {
        try {
            val isCharging = data[0].toInt() and 0xFF
            val batteryLevel = data[1].toInt() and 0xFF
            val voltage = ByteBuffer.wrap(data, 2, 4)
                .order(ByteOrder.LITTLE_ENDIAN)   // Set to the appropriate endianness of your device
                .float

            val batteryInfo = BatteryInfo(
                isCharging == 1,
                batteryLevel,
                voltage
            )

            handler.callBack.onBatteryInfoRsp(batteryInfo, handler)
        } catch (e: Exception) {
            e.printStackTrace()
        }
    }
}