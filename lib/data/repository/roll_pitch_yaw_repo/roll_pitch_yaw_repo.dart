import 'package:drift/drift.dart';
import 'package:flex_sense/data/data_source/local/drift/app_database.dart';

abstract class RollPitchYawRepo {
  Future<void> insertRollPitchYawData(RollPitchYawEntityData rollPitchYawEntity);
  Future<void> insertRollPitchYawDataList(List<RollPitchYawEntityData> rollPitchYawEntityList);

  MultiSelectable<RollPitchYawEntityData> get({
    String? deviceAddress,
    DateTime? fromTime,
    DateTime? toTime,
  });

  MultiSelectable<RollPitchYawEntityData> getLatest({
    int limit = 1,
  });

  Future<void> deleteAll();
}