package com.example.flex_sense.core

import android.bluetooth.BluetoothDevice
import com.example.flex_sense.core.handler.DeviceHandler
import com.example.flex_sense.core.model.DeviceInfo

interface CoreHandlerCallBack {
     fun onFoundDevice(device: BluetoothDevice)

     fun onConnected(handler: DeviceHandler)

     fun onDisConnected(handler: DeviceHandler)

     fun onTempDataReceived(data: DeviceInfo, handler: DeviceHandler)

     fun onThermLogReceived(data: List<DeviceInfo>, handler: DeviceHandler)

     fun onDeviceInfoUpdated(handler: DeviceHandler)
}