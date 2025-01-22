import 'dart:io';

import 'package:csv/csv.dart';
import 'package:flex_sense/application/util/date_time_utils.dart';
import 'package:flex_sense/data/data_source/local/drift/app_database.dart';
import 'package:path_provider/path_provider.dart';

class CsvUtils {
  static Future<File> convertImuToCsv(List<ImuEntityData> imuList) async {
    final headers = [
      'DeviceAddress',
      'Time',
      'AccX',
      'AccY',
      'AccZ',
      'GyrosX',
      'GyrosY',
      'GyrosZ',
      'Roll',
      'Pitch',
      'Yaw',
    ];

    List<List<dynamic>> listOfLists = [];
    listOfLists.add(headers);

    for (var i = 0; i < imuList.length; i++) {
      final element = imuList[i];

      final list = [
        element.deviceAddress,
        element.time.toString(),
        element.accX.toString(),
        element.accY.toString(),
        element.accZ.toString(),
        element.gyrosX.toString(),
        element.gyrosY.toString(),
        element.gyrosZ.toString(),
        element.roll.toString(),
        element.pitch.toString(),
        element.yaw.toString(),
      ];

      listOfLists.add(list);
    }

    final csvString = const ListToCsvConverter().convert(listOfLists);

    final Directory tempDir = await getTemporaryDirectory();
    final String tempPath = tempDir.path;
    final lastDataTime = imuList.last.time;

    final File csvFile = File('$tempPath/imu_${lastDataTime.toFileFormattedDate}.csv');

    await csvFile.writeAsString(csvString);

    return csvFile;
  }

  static Future<File> convertMagneticToCsv(List<MagneticEntityData> magneticList) async {
    final headers = [
      'DeviceAddress',
      'Time',
      'MagneticX',
      'MagneticY',
      'MagneticZ',
    ];

    List<List<dynamic>> listOfLists = [];
    listOfLists.add(headers);

    for (var i = 0; i < magneticList.length; i++) {
      final element = magneticList[i];

      final list = [
        element.deviceAddress,
        element.time.toString(),
        element.x.toString(),
        element.y.toString(),
        element.z.toString(),
      ];

      listOfLists.add(list);
    }

    final csvString = const ListToCsvConverter().convert(listOfLists);

    final Directory tempDir = await getTemporaryDirectory();
    final String tempPath = tempDir.path;
    final lastDataTime = magneticList.last.time;

    final File csvFile = File('$tempPath/magnetic_${lastDataTime.toFileFormattedDate}.csv');

    await csvFile.writeAsString(csvString);

    return csvFile;
  }

  static Future<File> convertPressureToCsv(List<PressureEntityData> pressureList) async {
    final headers = [
      'DeviceAddress',
      'Time',
      for (int i = 1; i <= 14; i++) 'Vol Id$i',
    ];

    List<List<dynamic>> listOfLists = [];
    listOfLists.add(headers);

    for (var i = 0; i < pressureList.length; i++) {
      final element = pressureList[i];

      final list = [
        element.deviceAddress,
        element.time.toString(),
        element.index.toString(),
        element.voltage.toString(),
      ];

      listOfLists.add(list);
    }

    // Group by time function
    for (var i = 0; i < listOfLists.length; i++) {
      final element = listOfLists[i];
      final time = element[1];

      final sameTimeList = listOfLists.where((element) => element[1] == time).toList();

      if (sameTimeList.length > 1) {
        final voltageList = sameTimeList.map((e) => e[3]).toList();
        // final voltageListString = voltageList.join(',');

        final firstElement = sameTimeList.first;
        firstElement[3] = voltageList;
        firstElement.removeAt(2);

        for (var j = 1; j < sameTimeList.length; j++) {
          listOfLists.remove(sameTimeList[j]);
        }
      }
    }

    final csvString = const ListToCsvConverter().convert(listOfLists);

    final Directory tempDir = await getTemporaryDirectory();
    final String tempPath = tempDir.path;
    final lastDataTime = pressureList.last.time;

    final File csvFile = File('$tempPath/pressure_${lastDataTime.toFileFormattedDate}.csv');

    await csvFile.writeAsString(csvString);

    return csvFile;
  }
}
