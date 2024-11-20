import 'package:drift/drift.dart';
import 'package:flex_sense/data/data_source/local/drift/app_database.dart';

abstract class ImuRepo {
  Future<void> insertImuData(ImuEntityData imuEntity);
  Future<void> insertImuDataList(List<ImuEntityData> imuEntityList);

  MultiSelectable<ImuEntityData> get({
    String? deviceAddress,
    DateTime? fromTime,
    DateTime? toTime,
  });

  MultiSelectable<ImuEntityData> getLatest({
    int limit = 1,
  });

  Future<void> deleteAll();
}
