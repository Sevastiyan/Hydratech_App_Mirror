package com.example.flex_sense.core.command

import com.example.flex_sense.core.enum.CommandCode
import com.example.flex_sense.core.handler.DeviceHandler


object SetTimeStampCmd {
    fun send(handler: DeviceHandler) {
        val builder = CommandBuilder.build(CommandCode.TIMESTAMP_SET)

        //SEND DATA
        handler.write(builder)
    }
}