package com.example.feet_sensor_sdk.core.handler.notify

import com.example.feet_sensor_sdk.core.handler.DeviceHandler
import com.example.feet_sensor_sdk.core.model.AccelData
import com.example.feet_sensor_sdk.core.model.GyroData
import com.example.feet_sensor_sdk.core.model.ImuData
import java.nio.ByteBuffer
import java.nio.ByteOrder

const val NUM_IMU_VALUES = 108   // Total number of int16_t values
const val NUM_SAMPLES = 18

object ImuNotifiedHandler {
    fun handle(data: ByteArray, handler: DeviceHandler, msgIndex: Int) {
        try {
            val accelXs : MutableList<Short> = mutableListOf()
            val accelYs : MutableList<Short> = mutableListOf()
            val accelZs : MutableList<Short> = mutableListOf()

            val gyroXs : MutableList<Short> = mutableListOf()
            val gyroYs : MutableList<Short> = mutableListOf()
            val gyroZs : MutableList<Short> = mutableListOf()

            val buffer = ByteBuffer.wrap(data)
            buffer.order(ByteOrder.LITTLE_ENDIAN)

            // Skip header (if any), then parse epoch_time (8 bytes)
            // Assuming header is already handled or not present in this buffer
            val epochTime = buffer.long

            // Parse IMU data (60 int16_t values)
            val rawImuData = ShortArray(NUM_IMU_VALUES)
            for (i in 0 until NUM_IMU_VALUES) {
                rawImuData[i] = buffer.short
            }

            // Iterate over the samples
            for (i in 0 until NUM_SAMPLES) {
                val imuIdx = i * 6

                // Extract accelerometer and gyroscope data
                val accelX = rawImuData[imuIdx]
                val accelY = rawImuData[imuIdx + 1]
                val accelZ = rawImuData[imuIdx + 2]
                val gyroX = rawImuData[imuIdx + 3]
                val gyroY = rawImuData[imuIdx + 4]
                val gyroZ = rawImuData[imuIdx + 5]

                // Create an IMUSample instance
                accelXs.add(accelX)
                accelYs.add(accelY)
                accelZs.add(accelZ)
                gyroXs.add(gyroX)
                gyroYs.add(gyroY)
                gyroZs.add(gyroZ)
            }

            val accelData = AccelData(accelXs, accelYs, accelZs)
            val gyroData = GyroData(gyroXs, gyroYs, gyroZs)
            val imuData = ImuData(accelData, gyroData, epochTime, msgIndex)

            handler.callBack.onImuNotified(imuData, handler)

        } catch (e: Exception) {
            println(e)
            e.printStackTrace()
        }
    }
}