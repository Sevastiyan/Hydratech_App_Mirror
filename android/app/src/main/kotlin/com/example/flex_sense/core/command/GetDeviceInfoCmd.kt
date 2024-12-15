package com.example.flex_sense.core.command

import com.example.flex_sense.core.command.CommandBuilder
import com.example.flex_sense.core.enum.CommandCode
import com.example.flex_sense.core.handler.DeviceHandler


object GetDeviceInfoCmd {
    fun send(handler: DeviceHandler) {
        val builder = CommandBuilder.build(CommandCode.PACKET_CMD_DEVICE_INFO_GET)
        handler.write(builder)
    }
}