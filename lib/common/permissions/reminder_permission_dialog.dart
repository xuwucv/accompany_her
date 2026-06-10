import 'package:flutter/material.dart';

import '../../features/care_reminders/domain/services/care_reminder_notification_scheduler.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_radius.dart';
import '../../theme/app_spacing.dart';

Future<void> showReminderPermissionDialog({
  required BuildContext context,
  required CareReminderNotificationScheduler scheduler,
  required List<ReminderPermissionStatus> permissions,
}) {
  return showDialog<void>(
    context: context,
    requestFocus: false,
    builder: (context) {
      return _ReminderPermissionDialog(
        scheduler: scheduler,
        permissions: permissions,
      );
    },
  );
}

class _ReminderPermissionDialog extends StatefulWidget {
  const _ReminderPermissionDialog({
    required this.scheduler,
    required this.permissions,
  });

  final CareReminderNotificationScheduler scheduler;
  final List<ReminderPermissionStatus> permissions;

  @override
  State<_ReminderPermissionDialog> createState() =>
      _ReminderPermissionDialogState();
}

class _ReminderPermissionDialogState extends State<_ReminderPermissionDialog>
    with WidgetsBindingObserver {
  late List<ReminderPermissionStatus> _permissions;
  late bool _usesStrongPermissionCheck;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _permissions = widget.permissions;
    _usesStrongPermissionCheck = widget.permissions.any((permission) {
      return permission.type == ReminderPermissionType.fullScreenIntent;
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshPermissions();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final missingPermissions =
        _permissions.where((permission) => !permission.isGranted).toList()
          ..sort((a, b) {
            return _permissionSortValue(
              a.type,
            ).compareTo(_permissionSortValue(b.type));
          });

    return LayoutBuilder(
      builder: (context, constraints) {
        return AlertDialog(
          title: Text(l10n.careReminderPermissionDeniedTitle),
          content: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: constraints.maxHeight * 0.62,
              maxWidth: 420,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.careReminderPermissionDeniedDescription),
                  const SizedBox(height: AppSpacing.md),
                  for (final permission in missingPermissions) ...[
                    _ReminderPermissionTile(
                      icon: _permissionIcon(permission.type),
                      title: _permissionTitle(l10n, permission.type),
                      description: _permissionDescription(
                        l10n,
                        permission.type,
                      ),
                      actionLabel: l10n.careReminderPermissionSettingsAction,
                      confirmLabel:
                          permission.type == ReminderPermissionType.autoStart
                          ? l10n.careReminderPermissionConfirmAction
                          : null,
                      onOpen: () async {
                        await widget.scheduler.openReminderPermissionSettings(
                          permission.type,
                        );
                        await _refreshPermissions();
                      },
                      onConfirm:
                          permission.type == ReminderPermissionType.autoStart
                          ? () async {
                              await widget.scheduler.confirmReminderPermission(
                                permission.type,
                              );
                              await _refreshPermissions();
                            }
                          : null,
                    ),
                    if (permission != missingPermissions.last)
                      const SizedBox(height: AppSpacing.sm),
                  ],
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.careReminderPermissionDeniedAction),
            ),
          ],
        );
      },
    );
  }

  Future<void> _refreshPermissions() async {
    final permissions = _usesStrongPermissionCheck
        ? await widget.scheduler.checkStrongReminderPermissions()
        : await widget.scheduler.checkWeakReminderPermissions();

    if (!mounted) {
      return;
    }

    setState(() {
      _permissions = permissions;
    });
  }

  IconData _permissionIcon(ReminderPermissionType type) {
    return switch (type) {
      ReminderPermissionType.notification => Icons.notifications_outlined,
      ReminderPermissionType.exactAlarm => Icons.alarm,
      ReminderPermissionType.fullScreenIntent => Icons.open_in_full,
      ReminderPermissionType.batteryOptimization => Icons.battery_saver,
      ReminderPermissionType.autoStart => Icons.restart_alt,
    };
  }

  int _permissionSortValue(ReminderPermissionType type) {
    return switch (type) {
      ReminderPermissionType.autoStart => 0,
      ReminderPermissionType.notification => 1,
      ReminderPermissionType.exactAlarm => 2,
      ReminderPermissionType.fullScreenIntent => 3,
      ReminderPermissionType.batteryOptimization => 4,
    };
  }

  String _permissionTitle(AppLocalizations l10n, ReminderPermissionType type) {
    return switch (type) {
      ReminderPermissionType.notification =>
        l10n.careReminderPermissionNotification,
      ReminderPermissionType.exactAlarm =>
        l10n.careReminderPermissionExactAlarm,
      ReminderPermissionType.fullScreenIntent =>
        l10n.careReminderPermissionFullScreen,
      ReminderPermissionType.batteryOptimization =>
        l10n.careReminderPermissionBattery,
      ReminderPermissionType.autoStart => l10n.careReminderPermissionAutoStart,
    };
  }

  String _permissionDescription(
    AppLocalizations l10n,
    ReminderPermissionType type,
  ) {
    return switch (type) {
      ReminderPermissionType.notification =>
        l10n.careReminderPermissionNotificationDescription,
      ReminderPermissionType.exactAlarm =>
        l10n.careReminderPermissionExactAlarmDescription,
      ReminderPermissionType.fullScreenIntent =>
        l10n.careReminderPermissionFullScreenDescription,
      ReminderPermissionType.batteryOptimization =>
        l10n.careReminderPermissionBatteryDescription,
      ReminderPermissionType.autoStart =>
        l10n.careReminderPermissionAutoStartDescription,
    };
  }
}

class _ReminderPermissionTile extends StatelessWidget {
  const _ReminderPermissionTile({
    required this.icon,
    required this.title,
    required this.description,
    required this.actionLabel,
    required this.onOpen,
    this.confirmLabel,
    this.onConfirm,
  });

  final IconData icon;
  final String title;
  final String description;
  final String actionLabel;
  final Future<void> Function() onOpen;
  final String? confirmLabel;
  final Future<void> Function()? onConfirm;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        border: Border.all(color: colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: colorScheme.primary),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  alignment: WrapAlignment.end,
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: [
                    TextButton(onPressed: onOpen, child: Text(actionLabel)),
                    if (confirmLabel != null && onConfirm != null)
                      FilledButton(
                        onPressed: onConfirm,
                        child: Text(confirmLabel!),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
