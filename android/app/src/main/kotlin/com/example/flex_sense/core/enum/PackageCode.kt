package com.example.flex_sense.core.enum

// TODO: update to sensor value
enum class PackageCode {
    START,
    EOF;

    fun getValue(): ByteArray {
        return when (this) {
            START -> byteArrayOf(0xAA.toByte())
            EOF -> byteArrayOf(0x0D, 0x0A)
        }
    }
}