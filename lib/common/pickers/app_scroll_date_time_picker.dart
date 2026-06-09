import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:scroll_datetime_picker/scroll_datetime_picker.dart';

import '../../l10n/app_localizations.dart';
import '../../theme/app_radius.dart';
import '../../theme/app_spacing.dart';

enum AppScrollDateTimePickerMode { date, time, monthDay, monthDate }

Future<DateTime?> showAppScrollDateTimePicker({
  required BuildContext context,
  required DateTime initialDate,
  required DateTime minDate,
  required DateTime maxDate,
  required AppScrollDateTimePickerMode mode,
}) {
  FocusManager.instance.primaryFocus?.unfocus();

  var selectedDate = initialDate;
  final colorScheme = Theme.of(context).colorScheme;

  return showModalBottomSheet<DateTime>(
    context: context,
    requestFocus: false,
    showDragHandle: true,
    builder: (context) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            0,
            AppSpacing.md,
            AppSpacing.md,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ScrollDateTimePicker(
                itemExtent: 48,
                visibleItem: 5,
                infiniteScroll: mode == AppScrollDateTimePickerMode.time,
                dateOption: DateTimePickerOption(
                  dateFormat: DateFormat(
                    _datePattern(mode),
                    Localizations.localeOf(context).languageCode,
                  ),
                  minDate: minDate,
                  maxDate: maxDate,
                  initialDate: initialDate,
                ),
                centerWidget: DateTimePickerCenterWidget(
                  builder: (context, constraints, child) {
                    return DecoratedBox(
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer.withValues(
                          alpha: 0.45,
                        ),
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                    );
                  },
                ),
                style: DateTimePickerStyle(
                  activeStyle:
                      Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w700,
                      ) ??
                      TextStyle(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w700,
                      ),
                  inactiveStyle:
                      Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ) ??
                      TextStyle(color: colorScheme.onSurfaceVariant),
                  disabledStyle:
                      Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: colorScheme.outline,
                      ) ??
                      TextStyle(color: colorScheme.outline),
                ),
                onChange: (dateTime) => selectedDate = dateTime,
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(AppLocalizations.of(context).back),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        Navigator.of(context).pop(selectedDate);
                      },
                      child: Text(AppLocalizations.of(context).save),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

String _datePattern(AppScrollDateTimePickerMode mode) {
  return switch (mode) {
    AppScrollDateTimePickerMode.date => 'yyyyMMdd',
    AppScrollDateTimePickerMode.time => 'HHmm',
    AppScrollDateTimePickerMode.monthDay => 'dd',
    AppScrollDateTimePickerMode.monthDate => 'MMdd',
  };
}
