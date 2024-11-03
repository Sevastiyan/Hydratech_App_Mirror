package com.example.flex_sense.core.handler.response

import com.example.flex_sense.core.handler.DeviceHandler
import com.example.flex_sense.core.model.ErrorCode

object ErrorCodeRspHandler {
    fun handle(data: ByteArray, handler: DeviceHandler) {
        try {
            val imuSensor = data[0].toInt() and 0xFF
            val magSensor = data[1].toInt() and 0xFF
            val batteryMonitor = data[2].toInt() and 0xFF

            val errorCode = ErrorCode(imuSensor, magSensor, batteryMonitor)
            handler.callBack.onErrorCodeRsp(errorCode, handler)
        } catch (e: Exception) {
            e.printStackTrace()
        }
    }
}