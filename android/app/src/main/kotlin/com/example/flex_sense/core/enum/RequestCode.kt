package com.example.flex_sense.core.enum

// TODO: update to sensor value
enum class RequestCode {
    SET_EPOCH_TIME,
    GET_BAT_LEVEL;


    fun getValue(): ByteArray {
        return when (this) {
            SET_EPOCH_TIME -> byteArrayOf(0x01)
            GET_BAT_LEVEL -> byteArrayOf(0x08)
        }
    }

    companion object {
        fun fromValue(value: Int): RequestCode {
            return when (value) {
                1 -> SET_EPOCH_TIME
                8 -> GET_BAT_LEVEL
                else -> throw IllegalArgumentException("Invalid request codee")
            }
        }
    }
}