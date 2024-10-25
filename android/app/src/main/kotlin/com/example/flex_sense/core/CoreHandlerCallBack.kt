package com.example.flex_sense.core

import android.bluetooth.BluetoothDevice
import com.example.flex_sense.core.handler.DeviceHandler
import com.example.flex_sense.core.model.TempData

interface CoreHandlerCallBack {
     fun onFoundDevice(device: BluetoothDevice)

     fun onConnected(handler: DeviceHandler)

     fun onDisConnected(handler: DeviceHandler)

     fun onTempDataReceived(data: TempData, handler: DeviceHandler)

     fun onThermLogReceived(data: List<TempData>, handler: DeviceHandler)

     fun onDeviceInfoUpdated(handler: DeviceHandler)
}