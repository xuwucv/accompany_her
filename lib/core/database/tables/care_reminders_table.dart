part of '../app_database.dart';

@DataClassName('CareReminderRow')
class CareReminders extends Table {
  TextColumn get id => text()();
  TextColumn get petId => text()();
  TextColumn get petName => text()();
  TextColumn get typeKey => text()();
  TextColumn get typeLabel => text()();
  TextColumn get title => text()();
  TextColumn get note => text()();
  DateTimeColumn get scheduledAt => dateTime()();
  TextColumn get reminderStrength =>
      text().withDefault(const Constant('weak'))();
  TextColumn get recurrenceRule => text().withDefault(const Constant('once'))();
  BoolColumn get isDone => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
