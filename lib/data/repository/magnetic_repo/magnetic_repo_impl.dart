import 'package:drift/drift.dart';
import 'package:flex_sense/application/util/logger.dart';
import 'package:flex_sense/data/data_source/local/drift/app_database.dart';
import 'package:flex_sense/data/repository/magnetic_repo/magnetic_repo.dart';

class MagneticRepoImpl extends MagneticRepo {
  final AppDatabase appDatabase;

  MagneticRepoImpl(
    this.appDatabase,
  );

  @override
  MultiSelectable<MagneticEntityData> get({
    String? deviceAddress,
    DateTime? fromTime,
    DateTime? toTime,
  }) {
    final query = appDatabase.select(appDatabase.magneticEntity);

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
  Future<void> insertMagneticData(MagneticEntityData magneticEntity) async {
    await appDatabase.into(appDatabase.magneticEntity).insert(
          magneticEntity,
          mode: InsertMode.insertOrReplace,
        );
  }

  @override
  Future<void> insertMagneticDataList(List<MagneticEntityData> magneticEntityList) {
    return appDatabase.batch((batch) {
      for (final magneticEntity in magneticEntityList) {
        insertMagneticData(magneticEntity);
      }
    });
  }

  @override
  Future<void> deleteAll() async {
    try {
      await appDatabase.delete(appDatabase.magneticEntity).go();
    } catch (error) {
      Log.e("Error deleting Magnetic data: $error");
    }
  }

  @override
  MultiSelectable<MagneticEntityData> getLatest({int limit = 1}) {
    final query = appDatabase.select(appDatabase.magneticEntity);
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
