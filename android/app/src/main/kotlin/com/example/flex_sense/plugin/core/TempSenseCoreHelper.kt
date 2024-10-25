package com.example.flex_sense.plugin.core

import android.content.Context
import android.util.Log
import com.example.flex_sense.ble.BleStateController
import com.example.flex_sense.core.CoreHandler
import com.example.flex_sense.core.handler.DeviceHandler
import com.example.flex_sense.utils.SingletonHolder
import io.flutter.plugin.common.MethodChannel


class TempSenseCoreHelper private constructor(private val context: Context) {
    companion object : SingletonHolder<TempSenseCoreHelper, Context>(::TempSenseCoreHelper)

    fun getDevice(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            if (args == null){
                result.success(false)
                return
            }
            val address = args[0] as String
            val handler = CoreHandler.getInstance(context).getDevice(address)

            if (handler != null) {
                result.success(createDeviceMap(handler))
                return
            }

            result.success(null)
        } catch (e: Exception) {
            e.printStackTrace()
            result.success(null)
        }
    }

    fun test(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            if (args == null){
                result.success(false)
                return
            }
            val address = args[0] as String
            val handler = CoreHandler.getInstance(context).getDevice(address)

            if (handler != null) {
                Log.e("TAG", "test: $handler")
//                GetDeviceInfoHandler.send(handler)
                return
            }

            result.success(null)
        } catch (e: Exception) {
            e.printStackTrace()
            result.success(null)
        }

    }

    fun isEnableBle(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            val enable = BleStateController.getDefaultBleController(context).isBluetoothEnabled
            result.success(enable)
        } catch (e: Exception) {
            e.printStackTrace()
            result.success(false)
        }
    }

    fun reconnect(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            if (args == null){
                result.success(false)
                return
            }
            val address = args[0] as String
            CoreHandler.getInstance(context).reconnect(address)
            result.success(true)
        } catch (e: Exception) {
            e.printStackTrace()
            result.success(false)
        }
    }

    /**********************************************************************************************
                                            DEVICE CONNECTION
     *********************************************************************************************/

    fun startScan(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            CoreHandler.getInstance(context).startScan()
            result.success(true)
        } catch (e: Exception) {
            e.printStackTrace()
            result.success(false)
        }
    }

    fun stopScan(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            CoreHandler.getInstance(context).stopScan()
            result.success(true)
        } catch (e: Exception) {
            e.printStackTrace()
            result.success(false)
        }
    }

    fun connect(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            if (args == null){
                result.success(false)
                return
            }
            val address = args[0] as String
            CoreHandler.getInstance(context).requestToConnect(address)
            result.success(true)
        } catch (e: Exception) {
            e.printStackTrace()
            result.success(false)
        }
    }

    fun requestToDisconnect(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            if (args == null){
                result.success(false)
                return
            }
            val address = args[0] as String
            CoreHandler.getInstance(context).requestToDisconnect(address)
            result.success(true)
        } catch (e: Exception) {
            e.printStackTrace()
            result.success(false)
        }
    }

    fun setThermThreshold(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            if (args == null){
                result.success(false)
                return
            }

            val address = args[0] as String
            val isEnable = args[1] as Boolean
            val max = args[2] as Double
            val min = args[3] as Double
            Log.d("TAG", "setThermThreshold:address: $address, isEnable: $isEnable, max: $max, min: $min")
            val handler = CoreHandler.getInstance(context).getDevice(address)
            handler?.let {
//                SetThermThresholdCmd.send(isEnable,min,max,handler)
            }
            result.success(true)
        } catch (e: Exception) {
            e.printStackTrace()
            result.success(false)
        }
    }

    fun setEpochTime(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            if (args == null){
                result.success(false)
                return
            }

            val address = args[0] as String

            Log.d("TAG", "setEpochTime:address: $address")
            val handler = CoreHandler.getInstance(context).getDevice(address)
            handler?.let {
//                SetEpochTimeCmd.send(handler)
            }
            result.success(true)
        } catch (e: Exception) {
            e.printStackTrace()
            result.success(false)
        }
    }

    fun setMeasurementInterval(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            if (args == null){
                result.success(false)
                return
            }

            val address = args[0] as String
            val secs = args[1] as Int
            Log.d("TAG", "setMeasurementInterval:address: $address,secs: $secs")
            val handler = CoreHandler.getInstance(context).getDevice(address)
            handler?.let {
//                SetIntervalCmd.send(secs,handler)
            }
            result.success(true)
        } catch (e: Exception) {
            e.printStackTrace()
            result.success(false)
        }
    }

    fun getCurrentTemp(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            if (args == null){
                result.success(false)
                return
            }

            val address = args[0] as String
            val handler = CoreHandler.getInstance(context).getDevice(address)
            handler?.let {
//                GetCurrentTempCmd.get(handler)
            }
            result.success(true)
        } catch (e: Exception) {
            e.printStackTrace()
            result.success(false)
        }
    }

    fun getBatteryLevel(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            if (args == null){
                result.success(false)
                return
            }

            val address = args[0] as String
            val handler = CoreHandler.getInstance(context).getDevice(address)
            handler?.let {
//                GetBatteryLevelCmd.get(handler)
            }
            result.success(true)
        } catch (e: Exception) {
            e.printStackTrace()
            result.success(false)
        }
    }
    fun getThermLog(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            if (args == null){
                result.success(false)
                return
            }

            val address = args[0] as String
            val handler = CoreHandler.getInstance(context).getDevice(address)
            handler?.let {
//                ReceiveThermLogHandler.clearList()
//                GetThermLogCmd.get(handler)
            }
            result.success(true)
        } catch (e: Exception) {
            e.printStackTrace()
            result.success(false)
        }
    }

    fun createDeviceMap(handler: DeviceHandler): Map<String, Any> {
        return mapOf(
            /// When turn off Bluetooth, can't use getName() function
//            "name" to handler.getDevice().getName(),
            "address" to handler.getDevice().getAddress(),
            "isCharging" to handler.getDevice().isCharging,
            "batteryLevel" to handler.getDevice().batteryLevel,
            "hwVersion" to handler.getDevice().hwVersion,
            "fwVersion" to handler.getDevice().fwVersion,
            "model" to handler.getDevice().model,
            "serialNumber" to handler.getDevice().serialNumber
        )
    }
}