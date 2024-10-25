package com.example.flex_sense.core.command

import com.example.flex_sense.core.enum.RequestCode
import com.example.flex_sense.core.handler.DeviceHandler


object GetBatteryLevelCmd {
    fun get(handler: DeviceHandler) {
        val builder = CommandBuilder.build(RequestCode.GET_BAT_LEVEL)

        //SEND DATA
        handler.write(builder)
    }
}