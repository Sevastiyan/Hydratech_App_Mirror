package com.example.flex_sense.core.command

import android.util.Log
import com.example.flex_sense.core.enum.CommandCode
import com.example.flex_sense.core.handler.DeviceHandler
import com.example.flex_sense.utils.DateTimeUtils
import java.nio.ByteBuffer
import java.nio.ByteOrder


object SetTimeStampCmd {
    fun send(handler: DeviceHandler) {
        val builder = CommandBuilder.build(CommandCode.PACKET_CMD_TIMESTAMP_SET)

//        val epochTimeBytes = ByteArray(8)
//        val buffer = java.nio.ByteBuffer.wrap(epochTimeBytes)
//        buffer.order(java.nio.ByteOrder.LITTLE_ENDIAN) // Set endianness; use BIG_ENDIAN if required
//        buffer.putLong(epochTime)
//
//        // 5. Copy epochTimeBytes into the main packet array starting at index 4
//        System.arraycopy(epochTimeBytes, 0, packet, 4, 8)

        //SEND DATA
        handler.write(builder)
    }

//    private fun packMetaData(): ByteArray {
////        var data = byteArrayOf()
//        val epochTime = DateTimeUtils.getEpochTimeInSec().toUInt()
//        val buffer = ByteBuffer.allocate(4).order(ByteOrder.BIG_ENDIAN).putInt(epochTime.toInt())
//        Log.e("EpochTime", "epochTime: $epochTime, data: ${buffer.array().toHexString()}")
//        return buffer.array()
//    }
}