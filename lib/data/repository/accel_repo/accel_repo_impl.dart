import 'package:drift/src/runtime/query_builder/query_builder.dart';
import 'package:flex_sense/application/util/logger.dart';
import 'package:flex_sense/data/data_source/local/drift/app_database.dart';
import 'package:flex_sense/data/repository/accel_repo/accel_repo.dart';

class AccelRepoImpl extends AccelRepo {
  final AppDatabase appDatabase;

  AccelRepoImpl(
    this.appDatabase,
  );

  @override
  MultiSelectable<AccelEntityData> get({
    String? deviceAddress,
    DateTime? fromTime,
    DateTime? toTime,
  }) {
    final query = appDatabase.select(appDatabase.accelEntity);

    if (deviceAddress != null) {
      query.where((tbl) => tbl.deviceAddress.equals(deviceAddress));
    }

    if (fromTime != null) {
      query.where((tbl) => tbl.time.isBiggerOrEqualValue(fromTime));
    }

    if (toTime != null) {
      query.where((tbl) => tbl.time.isSmallerOrEqualValue(toTime));
    }

    return query;
  }

  @override
  Future<void> insertAccelData(AccelEntityData accelEntity) async {
    await appDatabase.into(appDatabase.accelEntity).insert(
          accelEntity,
          mode: InsertMode.insertOrReplace,
        );
  }

  @override
  Future<void> insertAccelDataList(List<AccelEntityData> accelEntityList) {
    return appDatabase.batch((batch) {
      for (final accelEntity in accelEntityList) {
        insertAccelData(accelEntity);
      }
    });
  }

  @override
  Future<void> deleteAll() async {
    try {
      await appDatabase.delete(appDatabase.accelEntity).go();
    } catch (error) {
      Log.e("Error deleting Accel data: $error");
    }
  }

  @override
  MultiSelectable<AccelEntityData> getLatest({int limit = 1}) {
    final query = appDatabase.select(appDatabase.accelEntity);
    query.orderBy([
      (t) => OrderingTerm(
            expression: t.time,
            mode: OrderingMode.desc,
          ),
    ]);
    query.limit(limit);
    return query;
  }
}
