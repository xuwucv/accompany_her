import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/pet.dart';

String formatPetAge(Pet pet, AppLocalizations l10n, {DateTime? now}) {
  final birthMonth = pet.birthMonth;
  if (birthMonth == null) {
    return pet.ageLabel;
  }

  final currentMonth = now ?? DateTime.now();
  final normalizedBirthMonth = DateTime(birthMonth.year, birthMonth.month);
  final normalizedCurrentMonth = DateTime(
    currentMonth.year,
    currentMonth.month,
  );
  final totalMonths =
      (normalizedCurrentMonth.year - normalizedBirthMonth.year) * 12 +
      normalizedCurrentMonth.month -
      normalizedBirthMonth.month;
  final clampedMonths = totalMonths < 0 ? 0 : totalMonths;
  final years = clampedMonths ~/ 12;
  final months = clampedMonths % 12;

  if (years == 0 && months == 0) {
    return l10n.ageLessThanOneMonth;
  }

  if (years == 0) {
    return l10n.ageMonthsOnly(months);
  }

  if (months == 0) {
    return l10n.ageYearsOnly(years);
  }

  return l10n.ageYearsMonths(years, months);
}
