package com.example.flex_sense.core.command

import com.example.flex_sense.core.command.CommandBuilder
import com.example.flex_sense.core.enum.CommandCode
import com.example.flex_sense.core.handler.DeviceHandler


object GetBatteryInfoCmd {
    fun send(handler: DeviceHandler) {
        val builder = CommandBuilder.build(CommandCode.BATTERY_INFO_GET)
        handler.write(builder)
    }
}