package com.example.flex_sense.core.handler.sub


import com.example.flex_sense.core.handler.DeviceHandler
import com.example.flex_sense.core.model.TempData
import com.example.flex_sense.utils.DateTimeUtils
import java.math.BigInteger


object ReceiveCurrentTempHandler {
    fun handle(data: ByteArray, handler: DeviceHandler) {
        try {
            // convert byte array into int
            // ex [0A, F3] -> 2803
            val intValue = BigInteger(data)
            val  temp = (intValue.toDouble() / 100)
            val data = TempData(DateTimeUtils.getEpochTimeInSec(),temp)

//            handler.callBack.onCurrentTemp(data, handler)
        }catch (e:Exception){
            e.printStackTrace()
        }
    }
}