package com.example.flex_sense.core.command

import com.example.flex_sense.core.enum.CommandCode
import com.example.flex_sense.core.handler.DeviceHandler


object GetDeviceInfoCmd {
    fun send(handler: DeviceHandler) {
        val builder = CommandBuilder.build(CommandCode.DEVICE_INFO_GET)

        //SEND DATA
        handler.write(builder)
    }
}