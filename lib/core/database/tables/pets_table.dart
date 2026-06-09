part of '../app_database.dart';

@DataClassName('PetRow')
class Pets extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get speciesKey => text()();
  TextColumn get kind => text()();
  TextColumn get ageLabel => text()();
  DateTimeColumn get birthMonth => dateTime().nullable()();
  TextColumn get nextCareLabel => text()();
  TextColumn get avatarKey => text()();
  BlobColumn get avatarBytes => blob().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
