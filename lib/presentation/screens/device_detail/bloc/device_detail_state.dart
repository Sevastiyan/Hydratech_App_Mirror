// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flex_sense/plugin/device_core/models/battery_info.dart';
import 'package:flex_sense/plugin/device_core/models/connected_device.dart';
import 'package:flex_sense/plugin/device_core/models/device_info.dart';
import 'package:flex_sense/plugin/device_core/models/error_code.dart';
import 'package:flex_sense/plugin/device_core/models/timestamp.dart';

class DeviceDetailState {
  ConnectedDevice? device;
  DeviceInfo? deviceInfo;
  TimeStamp? timeStamp;
  ErrorCode? errorCode;
  BatteryInfo? batteryInfo;

  DeviceDetailState({
    this.device,
    this.deviceInfo,
    this.timeStamp,
    this.errorCode,
    this.batteryInfo,
  });

  DeviceDetailState copyWith({
    ConnectedDevice? device,
    DeviceInfo? deviceInfo,
    TimeStamp? timeStamp,
    ErrorCode? errorCode,
    BatteryInfo? batteryInfo,
  }) {
    return DeviceDetailState(
      device: device ?? this.device,
      deviceInfo: deviceInfo ?? this.deviceInfo,
      timeStamp: timeStamp ?? this.timeStamp,
      errorCode: errorCode ?? this.errorCode,
      batteryInfo: batteryInfo ?? this.batteryInfo,
    );
  }
}
