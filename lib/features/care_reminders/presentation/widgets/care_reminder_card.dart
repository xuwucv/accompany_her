import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../theme/app_radius.dart';
import '../../../../theme/app_spacing.dart';
import '../../domain/entities/care_reminder.dart';

class CareReminderCard extends StatelessWidget {
  const CareReminderCard({
    required this.reminder,
    this.onEdit,
    this.onDelete,
    super.key,
  });

  final CareReminder reminder;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final color = _typeColor(colorScheme, reminder.typeKey);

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
              color: color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Icon(_typeIcon(reminder.typeKey), color: color),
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
                        '${reminder.petName} · ${reminder.typeLabel}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Icon(_statusIcon(reminder), size: 18, color: color),
                    if (onEdit != null || onDelete != null)
                      _ReminderActions(onEdit: onEdit, onDelete: onDelete),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  reminder.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.xs),
                _ReminderScheduleLabel(reminder: reminder),
                if (reminder.note.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    reminder.note,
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
      'feeding' => Icons.restaurant,
      'deworming' => Icons.health_and_safety,
      'bath' => Icons.shower,
      'vaccine' => Icons.vaccines,
      'weight' => Icons.monitor_weight,
      _ => Icons.medication,
    };
  }

  IconData _statusIcon(CareReminder reminder) {
    if (reminder.recurrenceRule != 'once') {
      return Icons.event_repeat;
    }

    return reminder.reminderStrength == 'strong'
        ? Icons.alarm
        : Icons.notifications_outlined;
  }

  Color _typeColor(ColorScheme colorScheme, String typeKey) {
    return switch (typeKey) {
      'feeding' => colorScheme.primary,
      'bath' => const Color(0xFF2374AB),
      'vaccine' => const Color(0xFF7B4FA3),
      'weight' => const Color(0xFF3F6F4F),
      _ => const Color(0xFF8A5A12),
    };
  }
}

enum _ReminderAction { edit, delete }

class _ReminderActions extends StatelessWidget {
  const _ReminderActions({required this.onEdit, required this.onDelete});

  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return PopupMenuButton<_ReminderAction>(
      padding: EdgeInsets.zero,
      position: PopupMenuPosition.under,
      constraints: const BoxConstraints(minWidth: 136),
      icon: const Icon(Icons.more_vert),
      onSelected: (action) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          switch (action) {
            case _ReminderAction.edit:
              onEdit?.call();
            case _ReminderAction.delete:
              onDelete?.call();
          }
        });
      },
      itemBuilder: (context) {
        return [
          if (onEdit != null)
            PopupMenuItem(
              value: _ReminderAction.edit,
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.edit),
                title: Text(l10n.edit),
              ),
            ),
          if (onDelete != null)
            PopupMenuItem(
              value: _ReminderAction.delete,
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.delete_outline),
                title: Text(l10n.delete),
              ),
            ),
        ];
      },
    );
  }
}

class _ReminderScheduleLabel extends StatelessWidget {
  const _ReminderScheduleLabel({required this.reminder});

  final CareReminder reminder;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final scheduleLabel = _timeLabel(l10n, reminder.scheduledAt);
    final frequencyLabel = _frequencyLabel(l10n, reminder.recurrenceRule);

    return Row(
      children: [
        Icon(Icons.schedule, size: 16, color: colorScheme.onSurfaceVariant),
        const SizedBox(width: AppSpacing.xs),
        Expanded(
          child: Text(
            '$scheduleLabel · $frequencyLabel',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }

  String _timeLabel(AppLocalizations l10n, DateTime scheduledAt) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final scheduledDay = DateTime(
      scheduledAt.year,
      scheduledAt.month,
      scheduledAt.day,
    );
    final time =
        '${scheduledAt.hour.toString().padLeft(2, '0')}:${scheduledAt.minute.toString().padLeft(2, '0')}';

    if (scheduledDay == today) {
      return l10n.careReminderDueToday(time);
    }

    if (scheduledDay == today.add(const Duration(days: 1))) {
      return l10n.careReminderDueTomorrow(time);
    }

    final date =
        '${scheduledAt.month.toString().padLeft(2, '0')}/${scheduledAt.day.toString().padLeft(2, '0')}';
    return l10n.careReminderDueDate(date, time);
  }

  String _frequencyLabel(AppLocalizations l10n, String recurrenceRule) {
    return switch (recurrenceRule) {
      'daily' => l10n.careReminderRepeatDaily,
      'weekly' => l10n.careReminderRepeatWeekly,
      'monthly' => l10n.careReminderRepeatMonthly,
      'yearly' => l10n.careReminderRepeatYearly,
      _ => l10n.careReminderRepeatOnce,
    };
  }
}
