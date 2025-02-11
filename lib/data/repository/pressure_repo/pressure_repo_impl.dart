import 'package:drift/drift.dart';
import 'package:flex_sense/application/util/logger.dart';
import 'package:flex_sense/data/data_source/local/drift/app_database.dart';
import 'package:flex_sense/data/repository/pressure_repo/pressure_repo.dart';

class PressureRepoImpl extends PressureRepo {
  final AppDatabase appDatabase;

  PressureRepoImpl(
    this.appDatabase,
  );

  @override
  MultiSelectable<PressureEntityData> get({
    String? deviceAddress,
    DateTime? fromTime,
    DateTime? toTime,
  }) {
    final query = appDatabase.select(appDatabase.pressureEntity);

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
  Future<void> insertPressureData(PressureEntityData pressureEntity) async {
    print('insert pressure instance');
    await appDatabase.into(appDatabase.pressureEntity).insert(
          pressureEntity,
          mode: InsertMode.insertOrReplace,
        );
  }

  @override
  Future<void> insertPressureDataList(List<PressureEntityData> pressureEntityList) {
    return appDatabase.batch((batch) {
      for (final pressureEntity in pressureEntityList) {
        insertPressureData(pressureEntity);
      }
    });
  }

  @override
  Future<void> deleteAll() async {
    try {
      await appDatabase.delete(appDatabase.pressureEntity).go();
    } catch (error) {
      Log.e("Error deleting Pressure data: $error");
    }
  }

  @override
  MultiSelectable<PressureEntityData> getLatest({int limit = 1}) {
    final query = appDatabase.select(appDatabase.pressureEntity);

    print('Getting pressure data');
    query.orderBy([
      (t) => OrderingTerm(expression: t.time, mode: OrderingMode.desc),
    ]);

    print('Got query');
    query.limit(limit);
    print('Query limited');
    return query;
  }
}
