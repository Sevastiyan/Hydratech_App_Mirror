import 'package:drift/drift.dart';
import 'package:flex_sense/application/util/logger.dart';
import 'package:flex_sense/data/data_source/local/drift/app_database.dart';
import 'package:flex_sense/data/repository/gyros_repo/gyros_repo.dart';

class GyrosRepoImpl extends GyrosRepo {
  final AppDatabase appDatabase;

  GyrosRepoImpl(
    this.appDatabase,
  );

  @override
  MultiSelectable<GyrosEntityData> get({
    String? deviceAddress,
    DateTime? fromTime,
    DateTime? toTime,
  }) {
    final query = appDatabase.select(appDatabase.gyrosEntity);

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
  Future<void> insertGyrosData(GyrosEntityData gyrosEntity) async {
    await appDatabase.into(appDatabase.gyrosEntity).insert(
          gyrosEntity,
          mode: InsertMode.insertOrReplace,
        );
  }

  @override
  Future<void> insertGyrosDataList(List<GyrosEntityData> gyrosEntityList) {
    return appDatabase.batch((batch) {
      for (final gyrosEntity in gyrosEntityList) {
        insertGyrosData(gyrosEntity);
      }
    });
  }

  @override
  Future<void> deleteAll() async {
    try {
      await appDatabase.delete(appDatabase.gyrosEntity).go();
    } catch (error) {
      Log.e("Error deleting Gyros data: $error");
    }
  }

  @override
  MultiSelectable<GyrosEntityData> getLatest({int limit = 1}) {
    final query = appDatabase.select(appDatabase.gyrosEntity);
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
