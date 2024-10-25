package com.example.flex_sense.core

import android.Manifest
import android.bluetooth.BluetoothAdapter
import android.bluetooth.BluetoothDevice
import android.bluetooth.BluetoothGatt
import android.bluetooth.BluetoothGattCallback
import android.bluetooth.BluetoothManager
import android.bluetooth.BluetoothProfile
import android.content.Context
import android.content.pm.PackageManager
import android.os.Handler
import android.os.Looper
import android.util.Log
import androidx.core.app.ActivityCompat
import com.example.flex_sense.ble.BleScanner
import com.example.flex_sense.ble.BleStateController
import com.example.flex_sense.core.handler.DeviceHandler
import com.example.flex_sense.core.handler.DeviceHandlerCallBack
import com.example.flex_sense.plugin.scanner.BleListenerCallBack
import com.example.flex_sense.utils.SingletonHolder
import java.util.Timer
import kotlin.concurrent.timerTask

class CoreHandler private constructor(private val context: Context) : DeviceHandlerCallBack,
    BleStateController.BluetoothStateListener {
    companion object : SingletonHolder<CoreHandler, Context>(::CoreHandler)
    private val tag = CoreHandler::class.java.simpleName

    private var connectedDevices: MutableList<DeviceHandler> = mutableListOf()

    private var callBack: CoreHandlerCallBack? = null
    private var bleCallback: BleListenerCallBack? = null

    private var bleStateController = BleStateController.getDefaultBleController(context)

    private val bluetoothAdapter: BluetoothAdapter by lazy {
        val bluetoothManager =
            context.getSystemService(Context.BLUETOOTH_SERVICE) as BluetoothManager
        return@lazy bluetoothManager.adapter
    }

    private var bluetoothAvailable = true

    /**
     * Contain list of device found
     * */
    private var scanDeviceList = ArrayList<BluetoothDevice>()

    /// BLE Scanner use to scan/stop device
    private var bleScanner: BleScanner? = null

    init {
        bleStateController.setListener(this)
    }


    /**********************************************************************************************
     *  SCAN DEVICE
     *********************************************************************************************/

    fun setListener(callBack: CoreHandlerCallBack) {
        this.callBack = callBack
    }

    fun setBleListener(callBack: BleListenerCallBack) {
        this.bleCallback = callBack
    }

    fun startScan() {
        scanDeviceList.clear()
        bleScanner = createBleScanner()
        bleScanner?.startScan()
    }

    private fun createBleScanner(): BleScanner {
        return  BleScanner(bluetoothAdapter.bluetoothLeScanner) {
            if(isExistInScanList(it)) return@BleScanner

            // add device to list
            scanDeviceList.add(it)
            callBack?.onFoundDevice(it)
        }
    }


    fun stopScan() {
        bleScanner?.stopScan()
        bleScanner = null
    }

    /**
     * Call this function after scan device found
     */
    fun requestToConnect(address: String) {
        Log.e(tag, "connect: $address")
        if(!bluetoothAvailable) {
            Log.e(tag,"Ignore when bluetooth is off!!!")
            return
        }

        // find BluetoothDevice in list scanned
        val findDevice = scanDeviceList.firstOrNull {it.address == address}

        if(findDevice == null) return

        // find DeviceHandler in list connected
        var deviceHandler = connectedDevices.firstOrNull {it.getDevice().getAddress() == address}

        Log.e(tag, "deviceHandler isExist: ${deviceHandler}")

        // device exist -> calling connect
        if(deviceHandler != null) {
            deviceHandler.requestToConnect()
            return
        }

        // device not exist -> create new DeviceHandler
        deviceHandler = DeviceHandler(context, findDevice, this)
        deviceHandler.requestToConnect()
        connectedDevices.add(deviceHandler)
    }

    fun reconnect(address: String, autoConnect: Boolean = false) {
        Log.e(tag, "reconnect: $address")
        if(!bluetoothAvailable) {
            Log.e(tag,"Ignore when bluetooth is off!!!")
            return
        }

        val bluetoothDevice = BluetoothAdapter.getDefaultAdapter().getRemoteDevice(address)

        // device not exist -> create new DeviceHandler
        val deviceHandler = DeviceHandler(context, bluetoothDevice, this)
        deviceHandler.requestToConnect(autoConnect)

        val index = connectedDevices.indexOfFirst{it.getDevice().getAddress() == address}

        if(index == -1) {
            connectedDevices.add(deviceHandler)
        } else {
            connectedDevices[index] = deviceHandler
        }
    }

    fun requestToDisconnect(address: String) {
        Log.e(tag, "requestToDisconnect: $address")
        // find DeviceHandler in list connected
        val device = connectedDevices.firstOrNull {it.getDevice().getAddress() == address}

        if(device == null) return

        connectedDevices.remove(device)

        device.requestToDisconnect()
    }

    fun getDevice(address: String): DeviceHandler? {
        val device = connectedDevices.firstOrNull{it.isEqual(address)}
        return device
    }

    fun enableBle() {
        bleStateController.enableBtAdapter()
    }

    private fun isExistInScanList( device: BluetoothDevice): Boolean {
        if(scanDeviceList.isEmpty()) return false
        val device = scanDeviceList.firstOrNull {it.address == device.address}
        return device != null
    }

    /**********************************************************************************************
     * DEVICE CONNECTION CHANGED LISTENER
     *********************************************************************************************/

    override fun onConnected(handler: DeviceHandler) {
        if(!connectedDevices.contains(handler)){
            connectedDevices.add(handler)
        }

        scanDeviceList.clear()
        callBack?.onConnected(handler)

        //GET DEVICE INFO
        Timer().schedule(timerTask {
            getInitFirstConnected(handler)
        }, 2000)
    }

    private fun getInitFirstConnected(device: DeviceHandler) {
        Log.e(tag, "getInitFirstConnected:")
//        GetDeviceInfoHandler.send(device)
//        GetCurrentTempCmd.get(device)
    }

    /**
     * May trigger when:
     * - request to disconnect
     * - bluetooth off
     * - far distance
     */
    override fun onDisConnected(handler: DeviceHandler) {
        Log.e(tag, "onDisConnected: ")
        callBack?.onDisConnected(handler)

        // peripheral not exist in connectedDeviceList
        // -> that's mean that peripheral has been request to disconnect by user
        // -> There'll no need to try to reconnect
        if(!connectedDevices.contains(handler)) {
            return
        }

        // trying to reconnect
        Log.e(tag, "start reconnecting: handler: ${handler.getDevice().model}")
//        handler.reconnect()
    }

//    override fun onCurrentTemp(data: TempData, handler: DeviceHandler) {
//        callBack?.onTempDataReceived(data, handler)
//    }
//
//    override fun onTempDataLog(data: List<TempData>, handler: DeviceHandler) {
//        callBack?.onThermLogReceived(data, handler)
//    }

    /**********************************************************************************************
     * BLUETOOTH STATE CHANGED LISTENER
     *********************************************************************************************/
    override fun onBluetoothOn() {
        bluetoothAvailable = true
        bleCallback?.onBluetoothOn()
        reconnectAll()

    }

    private fun reconnectAll() {
        Handler(Looper.getMainLooper()).postDelayed({
            for (device in connectedDevices) {
                Log.e(tag,"reconnectAll: ${device.getDevice().getAddress()}")
//                device.connect()
                reconnect(device.getDevice().getAddress(), true)
            }
        }, 2000)
    }

    override fun onBluetoothOff() {
        bluetoothAvailable = false
//        for (device in connectedDevices) {
//            device.requestToDisconnect()
//        }

        bleCallback?.onBluetoothOff()
    }

    /**********************************************************************************************
     * DEVICE INFO CHANGED LISTENER
     *********************************************************************************************/
//    override fun onDeviceInfoUpdated(handler: DeviceHandler) {
//        callBack?.onDeviceInfoUpdated(handler)
//    }

    /**********************************************************************************************
     * LIFECYCLE LISTENER
     *********************************************************************************************/
    fun onCreate() {
        bluetoothAvailable = bluetoothAdapter.isEnabled
    }

    fun onStart() {}

    fun onStop() {}

    fun onDestroy() {}
}