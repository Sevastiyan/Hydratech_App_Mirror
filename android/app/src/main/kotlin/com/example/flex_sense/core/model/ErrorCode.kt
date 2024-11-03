package com.example.flex_sense.core.model

data class ErrorCode(
    val imuSensor: Int,
    val magSensor: Int,
    val batteryMonitor: Int,
)