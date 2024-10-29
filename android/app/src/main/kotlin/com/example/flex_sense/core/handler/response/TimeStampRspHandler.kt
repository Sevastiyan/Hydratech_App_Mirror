package com.example.flex_sense.core.handler.response


import com.example.flex_sense.core.handler.DeviceHandler
import com.example.flex_sense.core.model.DeviceInfo
import com.example.flex_sense.utils.DateTimeUtils
import java.math.BigInteger


object TimeStampRspHandler {
    fun handle(data: ByteArray, handler: DeviceHandler) {
        try {
            // convert byte array into int
            // ex [0A, F3] -> 2803
            val intValue = BigInteger(data)
            val  temp = (intValue.toDouble() / 100)
//            val data = DeviceInfo(DateTimeUtils.getEpochTimeInSec(),temp)

//            handler.callBack.onCurrentTemp(data, handler)
        }catch (e:Exception){
            e.printStackTrace()
        }
    }
}