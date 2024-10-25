package com.example.flex_sense.core.handler

interface DeviceHandlerCallBack {
    //CONNECTION
    fun onConnected(handler: DeviceHandler)
    fun onDisConnected(handler: DeviceHandler)

//    // CURRENT TEMP
//    fun onCurrentTemp(data: TempData, handler: DeviceHandler)
//
//    fun onTempDataLog(data: List<TempData>, handler: DeviceHandler)
//
//    //DEVICE INFO
//    fun onDeviceInfoUpdated(handler: DeviceHandler)
}