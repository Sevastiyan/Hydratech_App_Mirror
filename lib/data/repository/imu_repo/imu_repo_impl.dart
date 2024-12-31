import 'package:drift/drift.dart';
import 'package:flex_sense/application/util/logger.dart';
import 'package:flex_sense/data/data_source/local/drift/app_database.dart';
import 'package:flex_sense/data/repository/imu_repo/imu_repo.dart';

class ImuRepoImpl extends ImuRepo {
  final AppDatabase appDatabase;

  ImuRepoImpl(
    this.appDatabase,
  );

  @override
  MultiSelectable<ImuEntityData> get({
    String? deviceAddress,
    DateTime? fromTime,
    DateTime? toTime,
  }) {
    final query = appDatabase.select(appDatabase.imuEntity);

    if (deviceAddress != null) {
      query.where((tbl) => tbl.deviceAddress.equals(deviceAddress));
    }

    if (fromTime != null) {
      query.where((tbl) => tbl.time.isBiggerThan(Variable(fromTime)));
    }

    if (toTime != null) {
      query.where((tbl) => tbl.time.isSmallerOrEqualValue(toTime));
    }

    return query;
  }

  @override
  Future<void> insertImuData(ImuEntityData imuEntity) async {
    await appDatabase.into(appDatabase.imuEntity).insert(
          imuEntity,
          mode: InsertMode.insertOrReplace,
        );
  }

  @override
  Future<void> insertImuDataList(List<ImuEntityData> imuEntityList) {
    return appDatabase.batch((batch) {
      for (final imuEntity in imuEntityList) {
        insertImuData(imuEntity);
      }
    });
  }

  @override
  Future<void> deleteAll() async {
    try {
      await appDatabase.delete(appDatabase.imuEntity).go();
    } catch (error) {
      Log.e("Error deleting IMU data: $error");
    }
  }

  @override
  MultiSelectable<ImuEntityData> getLatest({int limit = 1}) {
    final query = appDatabase.select(appDatabase.imuEntity);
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
