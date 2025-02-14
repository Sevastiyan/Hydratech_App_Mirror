import 'package:flex_sense/application/constants/ble_constant.dart';
import 'package:flex_sense/data/data_source/local/drift/app_database.dart';

class Magnetic {
  String address;
  DateTime time;
  final int x;
  final int y;
  final int z;

  Magnetic({
    required this.address,
    required this.time,
    required this.x,
    required this.y,
    required this.z,
  });

  static DateTime? _time; // Persist last recorded time

  static List<Magnetic> fromMapToMagneticList(dynamic map, DateTime time) {
    final List<Magnetic> magneticList = [];

    for (var i = 0; i < map['x'].length; i++) {
      if (_time == null) {
        _time = time; // Fallback safety check
      } else {
        _time = _time!.add(const Duration(milliseconds: BleConstant.magneticSampleCycle));
      }
      _time = DateTime(_time!.year, _time!.month, _time!.day, _time!.hour, _time!.minute, _time!.second, _time!.millisecond);

      final magnetic = Magnetic(
        address: map['address'],
        time: _time!,
        x: map['x'][i],
        y: map['y'][i],
        z: map['z'][i],
      );

      magneticList.add(magnetic);
    }

    return magneticList;
  }

  static void resetTime() {
    _time = null;
  }

  MagneticEntityData toMagneticEntityData() {
    return MagneticEntityData(
      deviceAddress: address,
      time: time,
      x: x,
      y: y,
      z: z,
    );
  }
}
