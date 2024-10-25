package com.example.flex_sense.core.handler.sub

import android.util.Log
import com.example.flex_sense.core.enum.RequestCode
import com.example.flex_sense.core.handler.DeviceHandler
import com.example.flex_sense.core.model.Packet
import com.example.flex_sense.utils.toHexString

object ReceiveDataHandler {
    fun handle(packet: Packet, handler: DeviceHandler) {
        Log.e("ReceiveDataHandler", "packet: ${packet.type} handle: ${packet.data.toHexString()}")
        when (packet.type) {
            RequestCode.GET_BAT_LEVEL -> {
                ReceiveBatteryLevelHandler.handle(packet.data, handler)
            }
//            RequestCode.GET_THERM_LOG -> {
//                ReceiveThermLogHandler.handle(packet.data, handler)
//            }
//            RequestCode.GET_CUR_TEMP -> {
//                ReceiveCurrentTempHandler.handle(packet.data, handler)
//            }
            else -> {}
        }
    }
}