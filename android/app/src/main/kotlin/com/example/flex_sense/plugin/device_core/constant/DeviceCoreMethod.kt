package com.example.flex_sense.plugin.device_core.constant

/** Make sure the method value matches the DeviceCoreMethod on Flutter side */
enum class DeviceCoreMethod(val value: String) {
    // Permissions
    IS_BLE_ENABLED("isBleEnabled"),
    HAS_BLE_PERMISSION("hasBlePermission"),

    // Scanning
    START_SCAN("startScan"),
    STOP_SCAN("stopScan"),

    // Connection
    CONNECT("connect"),
    DISCONNECT("disconnect"),
    RECONNECT("reconnect"),
    RECONNECT_DEVICES("reconnectDevices"),

    // Device commands
    GET_DEVICE_INFO("getDeviceInfo"),
    SET_TIME_STAMP("setTimeStamp"),
    GET_TIME_STAMP("getTimeStamp"),
    GET_ERROR_CODE("getErrorCode"),
    GET_BATTERY_INFO("getBatteryInfo"),
}
