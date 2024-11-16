import 'package:drift/drift.dart';
import 'package:flex_sense/data/data_source/local/drift/app_database.dart';

abstract class GyrosRepo {
  Future<void> insertGyrosData(GyrosEntityData gyrosEntity);
  Future<void> insertGyrosDataList(List<GyrosEntityData> gyrosEntityList);

  MultiSelectable<GyrosEntityData> get({
    String? deviceAddress,
    DateTime? fromTime,
    DateTime? toTime,
  });

  MultiSelectable<GyrosEntityData> getLatest({
    int limit = 1,
  });

  Future<void> deleteAll();
}