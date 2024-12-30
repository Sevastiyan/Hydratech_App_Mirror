import 'package:drift/drift.dart';

class PressureEntity extends Table {
  DateTimeColumn get time => dateTime()();
  IntColumn get index => integer()();
  RealColumn get voltage => real()();

  TextColumn get deviceAddress => text()();

  @override
  Set<Column> get primaryKey => {time};

}