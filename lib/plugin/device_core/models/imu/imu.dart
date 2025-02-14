import 'package:flex_sense/application/constants/ble_constant.dart';
import 'package:flex_sense/data/data_source/local/drift/app_database.dart';
import 'package:flex_sense/plugin/device_core/models/imu/accel.dart';
import 'package:flex_sense/plugin/device_core/models/imu/gyros.dart';
import 'package:flex_sense/plugin/device_core/models/imu/roll_pitch_yaw.dart';

class Imu {
  final String address;
  final DateTime time;
  final Accel accel;
  final Gyros gyros;
  final RollPitchYaw rollPitchYaw;

  Imu({
    required this.address,
    required this.time,
    required this.accel,
    required this.gyros,
    required this.rollPitchYaw,
  });

  static DateTime? _time; // Persist last recorded time

  static List<Imu> fromMapToImuList(dynamic map, DateTime time) {
    final List<Imu> imuList = [];
    
    for (var i = 0; i < map['accel']['x'].length; i++) {
      if (_time == null) {
        _time = time;
      } else {
        _time = _time!.add(const Duration(milliseconds: BleConstant.imuSampleCycle));
      }
      _time = DateTime(_time!.year, _time!.month, _time!.day, _time!.hour, _time!.minute, _time!.second, _time!.millisecond);

      final imu = Imu(
        address: map['address'],
        time: _time!,
        accel: Accel(
          address: map['address'],
          time: _time!,
          x: map['accel']['x'][i],
          y: map['accel']['y'][i],
          z: map['accel']['z'][i],
        ),
        gyros: Gyros(
          address: map['address'],
          time: _time!,
          x: map['gyros']['x'][i],
          y: map['gyros']['y'][i],
          z: map['gyros']['z'][i],
        ),
        rollPitchYaw: RollPitchYaw(
          address: map['address'],
          time: _time!,
          roll: map['rollPitchYaw']['roll'][i],
          pitch: map['rollPitchYaw']['pitch'][i],
          yaw: map['rollPitchYaw']['yaw'][i],
        ),
      );

      imuList.add(imu);
    }

    return imuList;
  }

  static void resetTime() {
    _time = null;
  }

  ImuEntityData toImuEntityData() {
    return ImuEntityData(
      deviceAddress: address,
      time: time,
      accX: accel.x,
      accY: accel.y,
      accZ: accel.z,
      gyrosX: gyros.x,
      gyrosY: gyros.y,
      gyrosZ: gyros.z,
      roll: rollPitchYaw.roll,
      pitch: rollPitchYaw.pitch,
      yaw: rollPitchYaw.yaw,
    );
  }
}
