package com.example.flex_sense.core.command

import android.util.Log
import com.example.flex_sense.core.enum.PackageCode
import com.example.flex_sense.core.enum.RequestCode
import com.example.flex_sense.utils.toHexString


// TODO: update to real sensor
object CommandBuilder {
    fun build(request: RequestCode, data: ByteArray? = null) : ByteArray {
        var packet = byteArrayOf()
        //  add start
        packet += PackageCode.START.getValue()

        // add request cmd
        packet += request.getValue()

        // add data
        if(data != null) {
            packet += data
        }

        // add end of file
        packet += PackageCode.EOF.getValue()

        Log.e("CommandBuilder", "code: ${request.name}, package: ${packet.toHexString()}")
        return packet
    }
}