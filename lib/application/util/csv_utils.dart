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
    // 1) Define the CSV headers
    final headers = <String>[
      'DeviceAddress',
      'Time',
      for (int i = 1; i <= 14; i++) 'Vol Id$i',
    ];

    // 2) Group data by (deviceAddress, time)
    //    (In most cases deviceAddress might be the same,
    //     but in case it varies, we include it in the grouping as well.)
    final Map<String, Map<DateTime, List<PressureEntityData>>> groupedData = {};
    for (final data in pressureList) {
      final key = data.deviceAddress;
      if (!groupedData.containsKey(key)) {
        groupedData[key] = {};
      }
      if (!groupedData[key]!.containsKey(data.time)) {
        groupedData[key]![data.time] = [];
      }
      groupedData[key]![data.time]!.add(data);
    }

    // 3) Build the list of rows, starting with the header
    final listOfLists = <List<dynamic>>[];
    listOfLists.add(headers);

    // 4) For each (deviceAddress -> time -> list of data), create exactly 1 row
    for (final deviceEntry in groupedData.entries) {
      final deviceAddress = deviceEntry.key;
      final timeMap = deviceEntry.value;

      for (final entry in timeMap.entries) {
        final time = entry.key;
        final pressureDataList = entry.value;

        // Create a row of length 16:
        //   index 0 => deviceAddress
        //   index 1 => time
        //   index 2..15 => 14 voltage columns
        final row = List<dynamic>.filled(16, '', growable: false);

        // Fill deviceAddress and time
        row[0] = deviceAddress;
        row[1] = time.toString();

        // Place each voltage in the correct "Vol IdX" column based on `index`
        //   If your index is 1-based (i.e. valid from 1..14),
        //   then Vol Id1 belongs at row[2], Vol Id2 at row[3], etc.

        // for (final pd in pressureDataList) {
        //   final idx = pd.index; // 1..14
        //   if (idx >= 1 && idx <= 14) {
        //     row[idx + 1] = pd.voltage;
        //   }
        // }

        // Now add this row to our list
        listOfLists.add(row);
      }
    }

    // 5) Convert to CSV string
    final csvString = const ListToCsvConverter().convert(listOfLists);

    // 6) Write to a file in the temp directory
    final Directory tempDir = await getTemporaryDirectory();
    final String tempPath = tempDir.path;

    // Use the last data's time for the file name
    final lastDataTime = pressureList.isNotEmpty ? pressureList.last.time : DateTime.now();
    final File csvFile = File('$tempPath/pressure_${lastDataTime.toFileFormattedDate}.csv');

    await csvFile.writeAsString(csvString);

    return csvFile;
  }
}
