import 'package:drift/drift.dart';
import 'package:flex_sense/application/util/logger.dart';
import 'package:flex_sense/data/data_source/local/drift/app_database.dart';
import 'package:flex_sense/data/repository/roll_pitch_yaw_repo/roll_pitch_yaw_repo.dart';

class RollPitchYawRepoImpl extends RollPitchYawRepo {
  final AppDatabase appDatabase;

  RollPitchYawRepoImpl(
    this.appDatabase,
  );

  @override
  MultiSelectable<RollPitchYawEntityData> get({
    String? deviceAddress,
    DateTime? fromTime,
    DateTime? toTime,
  }) {
    final query = appDatabase.select(appDatabase.rollPitchYawEntity);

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
  Future<void> insertRollPitchYawData(RollPitchYawEntityData rollPitchYawEntity) async {
    await appDatabase.into(appDatabase.rollPitchYawEntity).insert(
          rollPitchYawEntity,
          mode: InsertMode.insertOrReplace,
        );
  }

  @override
  Future<void> insertRollPitchYawDataList(List<RollPitchYawEntityData> rollPitchYawEntityList) {
    return appDatabase.batch((batch) {
      for (final rollPitchYawEntity in rollPitchYawEntityList) {
        insertRollPitchYawData(rollPitchYawEntity);
      }
    });
  }

  @override
  Future<void> deleteAll() async {
    try {
      await appDatabase.delete(appDatabase.rollPitchYawEntity).go();
    } catch (error) {
      Log.e("Error deleting RollPitchYaw data: $error");
    }
  }

  @override
  MultiSelectable<RollPitchYawEntityData> getLatest({int limit = 1}) {
    final query = appDatabase.select(appDatabase.rollPitchYawEntity);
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
