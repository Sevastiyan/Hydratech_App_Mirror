import 'package:drift/drift.dart';

class RollPitchYawEntity extends Table {
  DateTimeColumn get time => dateTime()();
  RealColumn get roll => real()();
  RealColumn get pitch => real()();
  RealColumn get yaw => real()();

  TextColumn get deviceAddress => text()();

  @override
  Set<Column> get primaryKey => {time};
}
