// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flex_sense/data/data_source/local/drift/app_database.dart';

class Pressure {
  String address;
  DateTime time;
  int index;
  double voltage;

  Pressure({
    required this.address,
    required this.time,
    required this.index,
    required this.voltage,
  });

  static List<Pressure> fromMapToPressureList(dynamic map) {
    final List<Pressure> pressureList = [];

    for (var i = 0; i < map['voltages'].length; i++) {
      final pressure = Pressure(
        address: map['address'],
        time: DateTime.now(),
        index: i,
        voltage: map['voltages'][i],
      );
      pressureList.add(pressure);
    }
    
    return pressureList;
  }

  PressureEntityData toPressureEntityData() {
    return PressureEntityData(
      deviceAddress: address,
      time: time,
      index: index,
      voltage: voltage,
    );
  }
}
