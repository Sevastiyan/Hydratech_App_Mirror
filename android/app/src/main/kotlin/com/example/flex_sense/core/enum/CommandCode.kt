package com.example.flex_sense.core.enum

enum class CommandCode {
    DEVICE_INFO_GET,
    DEVICE_INFO_RSP,
    TIMESTAMP_SET,
    TIMESTAMP_GET,
    TIMESTAMP_RESP,
    ERROR_CODE_GET,
    ERROR_CODE_RESP,
    BATTERY_INFO_GET,
    BATTERY_INFO_RESP,
    IMU_DATA_NOTIFY,
    MAG_DATA_NOTIFY,
    PRESSURE_NOTIFY;


    fun getValue(): ByteArray {
        return when (this) {
            DEVICE_INFO_GET -> byteArrayOf(0x03)
            DEVICE_INFO_RSP -> byteArrayOf(0x04)
            TIMESTAMP_SET -> byteArrayOf(0x05)
            TIMESTAMP_GET -> byteArrayOf(0x06)
            TIMESTAMP_RESP -> byteArrayOf(0x07)
            ERROR_CODE_GET -> byteArrayOf(0x0B) // 11
            ERROR_CODE_RESP -> byteArrayOf(0x0C) // 12
            BATTERY_INFO_GET -> byteArrayOf(0x0D) // 13
            BATTERY_INFO_RESP -> byteArrayOf(0x0E) // 14
            IMU_DATA_NOTIFY -> byteArrayOf(0x0F) // 15
            MAG_DATA_NOTIFY -> byteArrayOf(0x10) // 16
            PRESSURE_NOTIFY -> byteArrayOf(0x11) // 17
        }
    }

    companion object {
        fun fromValue(value: Int): CommandCode {
            return when (value) {
                3 -> DEVICE_INFO_GET
                4 -> DEVICE_INFO_RSP
                5 -> TIMESTAMP_SET
                6 -> TIMESTAMP_GET
                7 -> TIMESTAMP_RESP
                11 -> ERROR_CODE_GET
                12 -> ERROR_CODE_RESP
                13 -> BATTERY_INFO_GET
                14 -> BATTERY_INFO_RESP
                15 -> IMU_DATA_NOTIFY
                16 -> MAG_DATA_NOTIFY
                17 -> PRESSURE_NOTIFY
                else -> throw IllegalArgumentException("Invalid request codee")
            }
        }
    }
}
