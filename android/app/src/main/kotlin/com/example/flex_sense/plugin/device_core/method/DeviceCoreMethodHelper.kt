package com.example.flex_sense.plugin.device_core.method

import android.content.Context
import com.example.flex_sense.ble.BleStateController
import com.example.feet_sensor_sdk.core.CoreHandler
import com.example.feet_sensor_sdk.core.command.GetBatteryInfoCmd
import com.example.feet_sensor_sdk.core.command.GetDeviceInfoCmd
import com.example.feet_sensor_sdk.core.command.GetErrorCodeCmd
import com.example.feet_sensor_sdk.core.command.GetTimeStampCmd
import com.example.feet_sensor_sdk.core.command.SetTimeStampCmd
import com.example.feet_sensor_sdk.core.handler.DeviceHandler
import com.example.flex_sense.util.SingletonHolder
import io.flutter.plugin.common.MethodChannel


class DeviceCoreMethodHelper private constructor(private val context: Context) {
    companion object : SingletonHolder<com.example.feet_sensor_sdk.plugin.device_core.method.DeviceCoreMethodHelper, Context>(::DeviceCoreMethodHelper)

    /** Connection */

    fun isBleEnabled(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            val enable = BleStateController.getInstance(context).isBluetoothEnabled
            result.success(enable)
        } catch (e: Exception) {
            e.printStackTrace()
            result.success(false)
        }
    }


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
            if (args == null) {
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

    fun disconnect(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            if (args == null) {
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

    fun reconnect(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            if (args == null) {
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

    /** Command */

    fun getDeviceInfo(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            if (args == null) {
                result.success(false)
                return
            }

            val address = args[0] as String
            val handler = CoreHandler.getInstance(context).getDevice(address)

            handler?.let {
                GetDeviceInfoCmd.send(handler)
            }

            result.success(null)
        } catch (e: Exception) {
            e.printStackTrace()
            result.success(null)
        }
    }

    fun setTimeStamp(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            if (args == null) {
                result.success(false)
                return
            }

            val address = args[0] as String
            val epoch = args[1] as Long
            val handler = CoreHandler.getInstance(context).getDevice(address)

            handler?.let {
                SetTimeStampCmd.send(epoch, handler)
            }

            result.success(true)
        } catch (e: Exception) {
            e.printStackTrace()
            result.success(false)
        }
    }

    fun getTimeStamp(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            if (args == null) {
                result.success(false)
                return
            }

            val address = args[0] as String
            val handler = CoreHandler.getInstance(context).getDevice(address)

            handler?.let {
                GetTimeStampCmd.send(handler)
            }

            result.success(true)
        } catch (e: Exception) {
            e.printStackTrace()
            result.success(false)
        }
    }

    fun getErrorCode(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            if (args == null) {
                result.success(false)
                return
            }

            val address = args[0] as String
            val handler = CoreHandler.getInstance(context).getDevice(address)

            handler?.let {
                GetErrorCodeCmd.send(handler)
            }

            result.success(true)
        } catch (e: Exception) {
            e.printStackTrace()
            result.success(false)
        }
    }

    fun getBatteryInfo(args: ArrayList<*>?, result: MethodChannel.Result) {
        try {
            if (args == null) {
                result.success(false)
                return
            }

            val address = args[0] as String
            val handler = CoreHandler.getInstance(context).getDevice(address)

            handler?.let {
                GetBatteryInfoCmd.send(handler)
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
            "name" to handler.getDevice().getName(),
            "address" to handler.getDevice().getAddress(),
//            "isCharging" to handler.getDevice().isCharging,
//            "batteryLevel" to handler.getDevice().batteryLevel,
//            "hwVersion" to handler.getDevice().hwVersion,
//            "fwVersion" to handler.getDevice().fwVersion,
//            "model" to handler.getDevice().model,
//            "serialNumber" to handler.getDevice().serialNumber
        )
    }
}