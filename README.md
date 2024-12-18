# flex_sense

Flexo Flutter app

# Android setup
- Using Gradle 8.9, can try higher version and test, 
on gradle-wrapper.properties set "distributionUrl=https\://services.gradle.org/distributions/gradle-8.9-bin.zip"
- Use Java 17 to support device_info_pluse, check Requirements at https://pub.dev/packages/device_info_plus

# Feet SDK Android guide
The Feet SDK provides APIs to communicate with Feet sensor via BLE.
There are 2 important class when implement this SDK.
1. FeetSensorManager
Initiate this class with the Android context will create a singleton instance. Using this instance to perform some
essential methods such as "scan, connect, getDeviceInfo..."
2. FeetSensorManagerCallback
In BLE, in order to get data from Periperal device, we have to listen by callback.
To make it easier, all the essential callbacks are defined in the FeetSensorManagerCallback.
Just implement the FeetSensorManagerCallback in a desired class (you own class) and use FeetSensorManager().setListener(yourOwnClass)
to register listening from your class.

Ex: When listening in a Flutter Event plugin, we implement the callback:
    '''
    class DeviceCoreEventPlugin : FlutterPlugin,
    MethodChannel.MethodCallHandler, FeetSensorManagerCallback {

        override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
            try {
                mContext = binding.applicationContext
                val eventChannel = EventChannel(binding.binaryMessenger, eventChannel)
                eventChannel.setStreamHandler(eventHandler)

                // Register listener
                FeetSensorManager.getInstance(mContext).setListener(this)
            } catch (ex: Exception) {
                ex.printStackTrace()
            }
        }

        override fun onFoundDevice(device: BluetoothDevice) {

        }

        override fun onConnected(handler: DeviceHandler) {

        }
    }

    '''

- Using the aar Library
In the build.gradle(:app), add these configurations:

    '''
    repositories {
        flatDir {
            dirs 'libs'
        }
    }


    dependencies {
        implementation(name: 'the-sdk-name', ext: 'aar')
    }
    '''

Note that the 'libs' is the directory storing the sdk, and 'the-sdk-name' is the SDK file name.
The 'libs' is the same level with 'src' directory of the main Android project.


# Build the Android SDK to aar.
cd to /android 

Run this command
```sh

./gradlew :feet-sensor-sdk:assembleRelease

```

After the build completes, the AAR file will be located in the `feet-sensor-sdk/build/outputs/aar/` directory.
Copy the aar file to "libs" and configure like above guide.