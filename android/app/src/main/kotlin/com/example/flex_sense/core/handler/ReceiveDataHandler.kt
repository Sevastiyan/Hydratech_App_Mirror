package com.example.flex_sense.core.handler

import android.util.Log
import com.example.flex_sense.core.enum.CommandCode
import com.example.flex_sense.core.handler.notify.ImuNotifiedHandler
import com.example.flex_sense.core.handler.notify.MagNotifiedHandler
import com.example.flex_sense.core.handler.response.BatteryInfoRspHandler
import com.example.flex_sense.core.handler.response.DeviceInfoRspHandler
import com.example.flex_sense.core.handler.response.ErrorCodeRspHandler
import com.example.flex_sense.core.handler.response.TimeStampRspHandler
import com.example.flex_sense.core.model.Packet
import com.example.flex_sense.utils.toHexString

object ReceiveDataHandler {
    val TAG = ReceiveDataHandler::class.java.simpleName
    fun handle(packet: Packet, handler: DeviceHandler) {
//        Log.e("ReceiveDataHandler", "command code: ${packet.header.commandCode}")
        when (packet.header.commandCode) {

            /** Responses */

            CommandCode.PACKET_CMD_DEVICE_INFO_RSP -> {
                DeviceInfoRspHandler.handle(packet.data, handler)
            }

            CommandCode.TIMESTAMP_RESP -> {
                TimeStampRspHandler.handle(packet.data, handler)
            }

            CommandCode.ERROR_CODE_RESP -> {
                 ErrorCodeRspHandler.handle(packet.data, handler)
            }

            CommandCode.BATTERY_INFO_RESP -> {
                 BatteryInfoRspHandler.handle(packet.data, handler)
            }

            /** Notifications */

            CommandCode.IMU_DATA_NOTIFY -> {
                 ImuNotifiedHandler.handle(packet.data, handler)
            }

            CommandCode.MAG_DATA_NOTIFY -> {
                MagNotifiedHandler.handle(packet.data, handler)
            }

//            CommandCode.PRESSURE_NOTIFY -> {
//                 PressureNotifiedHandler.handle(packet.data, handler)
//            }

            else -> {}
        }
    }
}