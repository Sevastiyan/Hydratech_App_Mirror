// ignore_for_file: public_member_api_docs, sort_constructors_first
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

  static List<Magnetic> fromMapToMagneticList(dynamic map, DateTime time) {
    var _time = time;
    final List<Magnetic> magneticList = [];
    for (var i = 0; i < map['x'].length; i++) {
      if (i > 0) {
        _time = _time.add(const Duration(milliseconds: BleConstant.magneticSampleCycle));
      }
      final magnetic = Magnetic(
        address: map['address'],
        time: _time,
        x: map['x'][i],
        y: map['y'][i],
        z: map['z'][i],
      );
      magneticList.add(magnetic);
    }

    return magneticList;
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
