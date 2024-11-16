import 'package:drift/drift.dart';
import 'package:flex_sense/data/data_source/local/drift/app_database.dart';

abstract class AccelRepo {
  Future<void> insertAccelData(AccelEntityData accelEntity);
  Future<void> insertAccelDataList(List<AccelEntityData> accelEntityList);

  MultiSelectable<AccelEntityData> get({
    String? deviceAddress,
    DateTime? fromTime,
    DateTime? toTime,
  });

  MultiSelectable<AccelEntityData> getLatest({
    int limit = 1,
  });

  Future<void> deleteAll();
}
