part of '../app_database.dart';

@DataClassName('CareRecordRow')
class CareRecords extends Table {
  TextColumn get id => text()();
  TextColumn get petId => text()();
  TextColumn get petName => text()();
  TextColumn get typeKey => text()();
  TextColumn get typeLabel => text()();
  TextColumn get detailLabel => text()();
  TextColumn get note => text()();
  DateTimeColumn get recordedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
