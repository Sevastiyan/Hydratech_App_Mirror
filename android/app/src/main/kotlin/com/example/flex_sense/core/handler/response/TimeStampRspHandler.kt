package com.example.flex_sense.core.handler.response


import com.example.flex_sense.core.handler.DeviceHandler
import com.example.flex_sense.core.model.DeviceInfo
import com.example.flex_sense.core.model.TimeStamp
import com.example.flex_sense.utils.DateTimeUtils
import java.math.BigInteger
import java.nio.ByteBuffer
import java.nio.ByteOrder


object TimeStampRspHandler {
    fun handle(data: ByteArray, handler: DeviceHandler) {
        try {
            // Size of the epoch_time field (uint64_t)
            val EPOCH_TIME_SIZE = 8

            // Check if data contains enough bytes for epoch_time
            if (data.size < EPOCH_TIME_SIZE) {
                // Data is too short to contain epoch_time
                throw IllegalArgumentException("Data is too short to contain epoch_time")
            }

            // Create a ByteBuffer wrapping the data
            val buffer = ByteBuffer.wrap(data)
            buffer.order(ByteOrder.LITTLE_ENDIAN) // Change to BIG_ENDIAN if your protocol specifies

            // Extract the epoch_time from the data
            val epochTime = buffer.long
            // Test time value from epoch
            val time = DateTimeUtils.epochToDate(epochTime)
            println("Time: $time")

            val timeStamp = TimeStamp(epochTime)

            handler.callBack.onTimeStampRsp(timeStamp, handler)
        }catch (e:Exception){
            e.printStackTrace()
        }
    }
}