package com.example.flex_sense.core.model

import com.example.feet_sensor_sdk.core.model.AccelData
import com.example.feet_sensor_sdk.core.model.GyroData
import com.example.feet_sensor_sdk.core.model.RollPitchYaw

data class ImuData(
    val accelData: AccelData,
    val gyroData: GyroData,
    val rollPitchYaw: RollPitchYaw
)
