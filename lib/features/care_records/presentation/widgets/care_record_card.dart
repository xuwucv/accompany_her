import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../theme/app_radius.dart';
import '../../../../theme/app_spacing.dart';
import '../../domain/entities/care_record.dart';

class CareRecordCard extends StatelessWidget {
  const CareRecordCard({required this.record, super.key});

  final CareRecord record;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: _typeColor(
                colorScheme,
                record.typeKey,
              ).withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Icon(
              _typeIcon(record.typeKey),
              color: _typeColor(colorScheme, record.typeKey),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${record.petName} · ${record.typeLabel}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      _timeLabel(
                        AppLocalizations.of(context),
                        record.recordedAt,
                      ),
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  record.detailLabel,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                if (record.note.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    record.note,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _typeIcon(String typeKey) {
    return switch (typeKey) {
      'deworming' => Icons.medication,
      'bath' => Icons.shower,
      'vaccine' => Icons.vaccines,
      'weight' => Icons.monitor_weight,
      _ => Icons.restaurant,
    };
  }

  Color _typeColor(ColorScheme colorScheme, String typeKey) {
    return switch (typeKey) {
      'deworming' => const Color(0xFF8A5A12),
      'bath' => const Color(0xFF2374AB),
      'vaccine' => const Color(0xFF7B4FA3),
      'weight' => const Color(0xFF3F6F4F),
      _ => colorScheme.primary,
    };
  }

  String _timeLabel(AppLocalizations l10n, DateTime recordedAt) {
    final now = DateTime.now();
    final time =
        '${recordedAt.hour.toString().padLeft(2, '0')}:${recordedAt.minute.toString().padLeft(2, '0')}';

    if (now.year == recordedAt.year &&
        now.month == recordedAt.month &&
        now.day == recordedAt.day) {
      return l10n.careRecordTimeToday(time);
    }

    final date =
        '${recordedAt.month.toString().padLeft(2, '0')}/${recordedAt.day.toString().padLeft(2, '0')}';
    return l10n.careRecordTimeDate(date, time);
  }
}
