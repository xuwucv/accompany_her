import 'package:chongji/features/pets/domain/entities/pet.dart';
import 'package:chongji/features/pets/presentation/formatters/pet_age_formatter.dart';
import 'package:chongji/l10n/app_localizations_en.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final l10n = AppLocalizationsEn();

  test('formats age from birth month using current month', () {
    final pet = Pet(
      id: 'pet-1',
      name: 'Nugget',
      speciesKey: 'cat',
      kind: 'British Shorthair',
      ageLabel: '6 mo',
      birthMonth: DateTime(2025, 12),
      nextCareLabel: 'No notes yet',
      avatarKey: 'pet',
    );

    expect(formatPetAge(pet, l10n, now: DateTime(2026, 6, 9)), '6 mo');
    expect(formatPetAge(pet, l10n, now: DateTime(2026, 7, 1)), '7 mo');
    expect(formatPetAge(pet, l10n, now: DateTime(2027, 1, 1)), '1 yr 1 mo');
  });

  test(
    'falls back to saved age label for existing pets without birth month',
    () {
      const pet = Pet(
        id: 'pet-1',
        name: 'Nugget',
        speciesKey: 'cat',
        kind: 'British Shorthair',
        ageLabel: '6 mo',
        nextCareLabel: 'No notes yet',
        avatarKey: 'pet',
      );

      expect(formatPetAge(pet, l10n, now: DateTime(2027, 1, 1)), '6 mo');
    },
  );
}
