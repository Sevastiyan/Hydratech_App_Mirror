import 'package:drift/drift.dart';
import 'package:flex_sense/data/data_source/local/drift/app_database.dart';

abstract class MagneticRepo {
  Future<void> insertMagneticData(MagneticEntityData magneticEntity);
  Future<void> insertMagneticDataList(List<MagneticEntityData> magneticEntityList);

  MultiSelectable<MagneticEntityData> get({
    String? deviceAddress,
    DateTime? fromTime,
    DateTime? toTime,
  });

  Future<void> deleteAll();

  MultiSelectable<MagneticEntityData> getLatest({
    int limit = 1,
  });
}
