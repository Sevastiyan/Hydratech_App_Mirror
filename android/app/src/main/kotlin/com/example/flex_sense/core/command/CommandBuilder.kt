package com.example.flex_sense.core.command

import android.util.Log
import com.example.flex_sense.core.enum.CommandCode
import com.example.flex_sense.utils.toHexString


/** Data format layout
 *  Structure Variable Name Description
 *  Header:
 *  uint8_t cmd         (Packet command)
 *  uint8_t len         (Data length)
 *  uint16_t msg_index  (Message index)
 *
 *  Data:
 *  uint8_t data[256]   (Data (Max size 256 bytes))
 * */

object CommandBuilder {
    fun build(commandCode: CommandCode, data: ByteArray? = null): ByteArray {
        var packet = byteArrayOf()

        //  Add Command code
        packet += commandCode.getValue()

        // Currently, ignore the length and msg index by adding 0
        packet += 0.toByte()
        packet += 0.toByte()
        packet += 0.toByte()

        // add data
        if (data != null) {
            packet += data
        }

        Log.d("CommandBuilder", "code: ${commandCode.name}, package: ${packet.toHexString()}")
        return packet
    }
}