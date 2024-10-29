package com.example.flex_sense.core.command

import com.example.flex_sense.core.enum.CommandCode
import com.example.flex_sense.core.handler.DeviceHandler


object GetErrorCodeCmd {
    fun send(handler: DeviceHandler) {
        val builder = CommandBuilder.build(CommandCode.ERROR_CODE_GET)

        //SEND DATA
        handler.write(builder)
    }
}