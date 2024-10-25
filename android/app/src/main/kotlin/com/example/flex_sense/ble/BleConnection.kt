package com.example.flex_sense.ble

import android.annotation.SuppressLint
import android.bluetooth.BluetoothAdapter
import android.bluetooth.BluetoothDevice
import android.bluetooth.BluetoothGatt
import android.bluetooth.BluetoothGattCallback
import android.bluetooth.BluetoothGattCharacteristic
import android.bluetooth.BluetoothGattDescriptor
import android.bluetooth.BluetoothProfile
import android.content.Context
import android.os.*
import android.util.Log
import androidx.annotation.RequiresApi
import com.example.flex_sense.utils.toHexString
import java.io.*
import java.util.UUID

@SuppressLint("MissingPermission")
class BleConnection(
    private val context: Context,
    private var device: BluetoothDevice,
    private val callback: BleConnectionCallBack
) {
    private val tag = BleConnection::class.java.simpleName

    private var bluetoothGatt: BluetoothGatt? = null
    private var txCharacteristic: BluetoothGattCharacteristic? = null
    private var rxCharacteristic: BluetoothGattCharacteristic? = null

    private var subscribeNotificationCount = 0

    fun reconnect() {
        requestToConnect()
    }

    private val bluetoothGattCallback: BluetoothGattCallback = object : BluetoothGattCallback() {
        override fun onConnectionStateChange(gatt: BluetoothGatt, status: Int, newState: Int) {
            Log.e(
                tag,
                "onConnectionStateChange: device: ${gatt.device.name}, " +
                        "address: ${gatt.device.address}, newState: $newState, " +
                        "status> $status, gatt.discoverServices(): ${gatt.discoverServices()}"
            )

            when (newState) {
                BluetoothProfile.STATE_CONNECTED -> {
                    gatt.discoverServices()
                }

                BluetoothProfile.STATE_DISCONNECTED -> {
                    closeGattConnection()
                    callback.onDisconnected(gatt.device)
                }
            }
        }

        override fun onServicesDiscovered(gatt: BluetoothGatt, status: Int) {
            Log.e(tag, "onCharacteristicChanged: ${status}")
            if (status != BluetoothGatt.GATT_SUCCESS) {
                return
            }

            discoverService(gatt)
            setCharsNotification(gatt)
        }

        /**
         * find characteristic in service
         */
        private fun discoverService(gatt: BluetoothGatt) {
            gatt.services.forEach { service ->
                Log.e(tag, "discover Service service.uuid: ${service.uuid.toString()}")
                when (service.uuid.toString()) {
                    BleConstant.SERVICE_UUID -> {
                        Log.e(tag, "SERVICE_UUID: ${service.characteristics}")
                        service.characteristics.forEach { characteristic ->
                            Log.e(
                                tag,
                                "characteristics: ${characteristic.uuid.toString().lowercase()}"
                            )
                            when (characteristic.uuid.toString().lowercase()) {
                                BleConstant.TX_CHARACTERISTIC_UUID -> {
                                    txCharacteristic = characteristic
                                }

                                BleConstant.RX_CHARACTERISTIC_UUID -> {
                                    rxCharacteristic = characteristic
                                }
                            }
                        }
                    }

                    else -> {}
                }
            }
        }

        private fun setCharsNotification(gatt: BluetoothGatt) {
            subscribeNotificationCount += 1
            Log.e(tag, "setCharsNotification: $subscribeNotificationCount")
            if (txCharacteristic != null) {
                gatt.setCharacteristicNotification(txCharacteristic, true)
                val uuid = UUID.fromString(BleConstant.CCC_BITS_UUID)
                val descriptor = txCharacteristic!!.getDescriptor(uuid)
                if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) {
                    descriptor.value = BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE
                    gatt.writeDescriptor(descriptor)
                } else {
                    gatt.writeDescriptor(
                        descriptor,
                        BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE
                    )
                }
            }

            if (rxCharacteristic != null) {
                gatt.setCharacteristicNotification(rxCharacteristic, true)
                rxCharacteristic?.writeType = BluetoothGattCharacteristic.WRITE_TYPE_NO_RESPONSE
            }

            /**
             * Finish discover service -> device connected -> trigger callback
             */
            if (subscribeNotificationCount == 1) {
                Log.e(tag, "setCharsNotification finish")
                subscribeNotificationCount = 0
                callback.onConnected(gatt.device)
            }
        }

        override fun onMtuChanged(gatt: BluetoothGatt?, mtu: Int, status: Int) {
            super.onMtuChanged(gatt, mtu, status)
            Log.d(tag, "onMtuChanged")
        }

        //-----------------------------------------------------------------------------------------
        //	Callback triggered as a result of a remote characteristic notification.
        //-----------------------------------------------------------------------------------------
        //BELOW SDK 33
        override fun onCharacteristicChanged(
            gatt: BluetoothGatt,
            characteristic: BluetoothGattCharacteristic
        ) {
            Log.e(
                tag,
                "onDataReceived: ${
                    characteristic.uuid.toString().lowercase()
                }, data: ${characteristic.value.toHexString()}"
            )
            when (characteristic.uuid.toString().lowercase()) {
                BleConstant.TX_CHARACTERISTIC_UUID -> {
                    callback.onDataReceived(gatt.device, characteristic.value)
                }
            }
        }

        //ABOVE SDK 33
        override fun onCharacteristicChanged(
            gatt: BluetoothGatt,
            characteristic: BluetoothGattCharacteristic,
            value: ByteArray
        ) {
            Log.e(
                tag,
                "onDataReceived: ${
                    characteristic.uuid.toString().lowercase()
                }, data: ${value.toHexString()}"
            )
            when (characteristic.uuid.toString().lowercase()) {
                BleConstant.TX_CHARACTERISTIC_UUID -> {
                    callback.onDataReceived(gatt.device, value)
                }
            }
        }

        override fun onDescriptorWrite(
            gatt: BluetoothGatt?,
            descriptor: BluetoothGattDescriptor?,
            status: Int
        ) {
            super.onDescriptorWrite(gatt, descriptor, status)
            Log.d(tag, "onDescriptorWrite ${descriptor?.characteristic?.uuid}, status: $status")
        }
    }

    private fun closeGattConnection() {
        bluetoothGatt?.let { gatt ->
            callback.onDisconnected(gatt.device)
            gatt.disconnect()
            gatt.close()
            bluetoothGatt = null
            subscribeNotificationCount = 0
        }
    }

    fun requestToConnect(autoConnect: Boolean = false): Boolean {
        if (bluetoothGatt != null) {
            bluetoothGatt?.disconnect()
            bluetoothGatt?.close()
            bluetoothGatt = null
        }
        try {
            bluetoothGatt =
                device.connectGatt(
                    context,
                    autoConnect,
                    bluetoothGattCallback,
                    BluetoothDevice.TRANSPORT_LE
                )
            return true
        } catch (exception: Exception) {
            exception.printStackTrace()
            return false
        }
    }

    fun requestToDisconnect() {
        closeGattConnection()
    }

    fun write(data: String) {
        writeData(data.toByteArray())
    }

    fun write(data: ByteArray) {
        writeData(data)
    }

    private fun writeData(data: ByteArray) {
        try {
            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) {
                rxCharacteristic?.value = data
                val result = bluetoothGatt?.writeCharacteristic((rxCharacteristic))
                Log.e(
                    "BleConnectionTag",
                    "BLEConnection - writeData: $result: ${data.toHexString()}"
                )
            } else {
                val result = bluetoothGatt?.writeCharacteristic(
                    rxCharacteristic!!,
                    data,
                    BluetoothGattCharacteristic.WRITE_TYPE_NO_RESPONSE
                )
                Log.e(
                    "BleConnectionTag",
                    "BLEConnection - writeData: $result: ${data.toHexString()}"
                )
            }
        } catch (ex: IOException) {
            ex.printStackTrace()
        }
    }
}