package com.example.flex_sense.core.handler.sub

import com.example.flex_sense.core.handler.DeviceHandler
import com.example.flex_sense.core.model.TempData
import java.math.BigInteger

object ReceiveThermLogHandler {
    private var listTemp = mutableListOf<TempData>()
    private const val LIMIT_RANGE_TO_PUSH = 30
    fun handle(data: ByteArray, handler: DeviceHandler) {
        if(data.isEmpty()) {
//            handler.callBack.onTempDataLog(listTemp, handler)
            return
        }

        // parse data 2675 ==> real = 2675/100
        val timeByte = data.copyOfRange(0, 4)
        val tempByte = data.copyOfRange(4, data.size)
        val time = BigInteger(timeByte).toInt()
        val temp = BigInteger(tempByte).toDouble()

        listTemp.add(TempData(time, temp/ 100.0))

        if (listTemp.size > LIMIT_RANGE_TO_PUSH) {
            // Get first 30 items
            val first30Items = listTemp.take(LIMIT_RANGE_TO_PUSH)
            listTemp = listTemp.drop(LIMIT_RANGE_TO_PUSH).toMutableList()
//            handler.callBack.onTempDataLog(first30Items, handler)
        }
    }

    fun clearList() {
        listTemp.clear()
    }
}