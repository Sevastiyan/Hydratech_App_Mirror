package com.example.flex_sense.core.model

data class BatteryInfo(
    val isCharging: Boolean,
    val level: Int,
    val voltage: Float,
)