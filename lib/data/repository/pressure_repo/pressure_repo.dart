import 'package:drift/drift.dart';
import 'package:flex_sense/data/data_source/local/drift/app_database.dart';

abstract class PressureRepo {
  Future<void> insertPressureData(PressureEntityData pressureEntity);
  Future<void> insertPressureDataList(List<PressureEntityData> pressureEntityList);

  MultiSelectable<PressureEntityData> get({
    String? deviceAddress,
    DateTime? fromTime,
    DateTime? toTime,
  });

  Future<void> deleteAll();

  MultiSelectable<PressureEntityData> getLatest({
    int limit = 1,
  });
}