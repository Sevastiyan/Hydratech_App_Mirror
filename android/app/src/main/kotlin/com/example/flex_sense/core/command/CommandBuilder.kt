package com.example.flex_sense.core.command

import android.util.Log
import com.example.flex_sense.core.enum.PackageCode
import com.example.flex_sense.core.enum.CommandCode
import com.example.flex_sense.utils.toHexString


object CommandBuilder {
    fun build(commandCode: CommandCode, data: ByteArray? = null) : ByteArray {
        var packet = byteArrayOf()

        //  Add Command code
        packet += commandCode.getValue()

        // Currently, Ignore the length and msg index by adding 0
        // Add length
        packet += 0.toByte()
        // Add msg index
        packet += 0.toByte()
        packet += 0.toByte()

        // add data
        if(data != null) {
            packet += data
        }

        Log.d("CommandBuilder", "code: ${commandCode.name}, package: ${packet.toHexString()}")
        return packet
    }
}