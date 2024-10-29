package com.example.flex_sense.core.parser

import com.example.flex_sense.core.enum.CommandCode
import com.example.flex_sense.core.handler.DeviceHandler
import com.example.flex_sense.core.model.Packet
import com.example.flex_sense.utils.ByteUtils
import java.util.concurrent.ArrayBlockingQueue
import java.util.concurrent.BlockingQueue


class DataParser(private val handler: DeviceHandler, private  val callback: (Packet) -> Unit): Runnable {
    private val buffer: BlockingQueue<ByteArray> = ArrayBlockingQueue(500)

    override fun run() {
        while (!handler.executor.isShutdown &&
            !handler.executor.isTerminated
        ) {
            try {
                val data = buffer.take()
                parse(data)
            } catch (e: InterruptedException) {
                e.printStackTrace()
            }
        }
    }

    fun push(data: ByteArray) {
        buffer.put(data)
    }


   private fun parse(data: ByteArray) {
        val type = readCode(data)
       if (type != null) {
           val value = readValue(data)
           callback(Packet(type, value))
       }
    }

    private fun readCode(data: ByteArray) : CommandCode? {
        try {
            val type = data[1].toInt() and 0xFF
            return CommandCode.fromValue(type)
        }catch (e: Exception) {
            e.printStackTrace()
            return null
        }
    }

    /// [start(1byte=0xAA) , type(1byte) , data(nbytes) , eof(2bytes=0x0D0A)]
    private  fun readValue(data: ByteArray): ByteArray {
        return ByteUtils.subByteStartStopArray(data, 2, data.size - 2)
    }
}