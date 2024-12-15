package com.example.flex_sense.core.model

import com.example.flex_sense.core.model.AccelData
import com.example.flex_sense.core.model.GyroData
import com.example.flex_sense.core.model.RollPitchYaw

data class ImuData(
    val accelData: AccelData,
    val gyroData: GyroData,
    val rollPitchYaw: RollPitchYaw
)
