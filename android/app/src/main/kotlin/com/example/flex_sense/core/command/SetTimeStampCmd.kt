package com.example.flex_sense.core.command

import android.util.Log
import com.example.flex_sense.core.enum.CommandCode
import com.example.flex_sense.core.handler.DeviceHandler
import com.example.flex_sense.utils.DateTimeUtils
import java.nio.ByteBuffer
import java.nio.ByteOrder

// TODO: Review
object SetTimeStampCmd {
    fun send(epochTime: Long, handler: DeviceHandler) {
        // Divide by 1000 to convert from milliseconds to seconds
        val epochTimeBytes = formatEpochTime(epochTime/1000)
        val builder = CommandBuilder.build(CommandCode.PACKET_CMD_TIMESTAMP_SET, epochTimeBytes)

        handler.write(builder)
    }

    private fun formatEpochTime(epochTime: Long): ByteArray {
        // The size of the epoch_time in bytes (uint64_t)
        val EPOCH_TIME_SIZE = 8
        val buffer = ByteBuffer.allocate(EPOCH_TIME_SIZE)
        buffer.order(ByteOrder.LITTLE_ENDIAN)
        buffer.putLong(epochTime)
        return buffer.array()
    }
}