package com.example.flex_sense.core.model

data class ImuData(
    val accelData: AccelData,
    val gyroData: GyroData,
    val rollPitchYaw: RollPitchYaw
)
