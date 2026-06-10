import 'dart:async';

import 'package:alarm/alarm.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/notifications/local_notification_service.dart';
import '../features/care_reminders/domain/entities/care_reminder.dart';
import '../features/care_reminders/presentation/providers/care_reminders_providers.dart';
import '../l10n/app_localizations.dart';
import '../routing/app_router.dart';
import '../theme/app_theme.dart';

class ChongjiApp extends ConsumerWidget {
  const ChongjiApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
      builder: (context, child) {
        return _WeakReminderPopupListener(
          child: _AlarmRingListener(child: child ?? const SizedBox.shrink()),
        );
      },
    );
  }
}

class _WeakReminderPopupListener extends ConsumerStatefulWidget {
  const _WeakReminderPopupListener({required this.child});

  final Widget child;

  @override
  ConsumerState<_WeakReminderPopupListener> createState() =>
      _WeakReminderPopupListenerState();
}

class _WeakReminderPopupListenerState
    extends ConsumerState<_WeakReminderPopupListener> {
  static const _checkInterval = Duration(seconds: 30);
  static const _dueWindow = Duration(seconds: 90);

  final _shownDueKeys = <String>{};
  late final DateTime _startedAt;
  Timer? _timer;
  StreamSubscription<String>? _notificationTapSubscription;
  String? _visibleReminderKey;

  @override
  void initState() {
    super.initState();
    _startedAt = DateTime.now();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkDueReminders());
    _timer = Timer.periodic(_checkInterval, (_) => _checkDueReminders());
    _notificationTapSubscription = LocalNotificationService.notificationTaps
        .listen(_handleNotificationTap);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (final reminderId
          in LocalNotificationService.consumePendingNotificationTapReminderIds()) {
        _handleNotificationTap(reminderId);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _notificationTapSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }

  Future<void> _checkDueReminders() async {
    if (!mounted || _visibleReminderKey != null) {
      return;
    }

    final useCase = ref.read(getCareRemindersUseCaseProvider);
    final reminders = <CareReminder>[
      ...await useCase.call(),
      ...await useCase.reminded(limit: 20),
    ];
    final now = DateTime.now();

    for (final reminder in reminders) {
      final dueAt = _currentDueAt(reminder, now);
      if (dueAt == null || !_isDueNow(dueAt, now)) {
        continue;
      }

      final dueKey = '${reminder.id}-${dueAt.millisecondsSinceEpoch}';
      if (_shownDueKeys.contains(dueKey)) {
        continue;
      }

      await _showReminderDialog(reminder, dueKey);
      return;
    }
  }

  Future<void> _handleNotificationTap(String reminderId) async {
    if (!mounted || _visibleReminderKey != null) {
      return;
    }

    final reminder = await _findReminder(reminderId);
    if (reminder == null || !mounted) {
      return;
    }

    await _showReminderDialog(
      reminder,
      'notification-$reminderId-${DateTime.now().millisecondsSinceEpoch}',
      checkNextAfterDismiss: false,
    );
  }

  Future<CareReminder?> _findReminder(String reminderId) async {
    final useCase = ref.read(getCareRemindersUseCaseProvider);
    final reminders = <CareReminder>[
      ...await useCase.call(),
      ...await useCase.reminded(limit: 50),
    ];

    for (final reminder in reminders) {
      if (reminder.id == reminderId) {
        return reminder;
      }
    }

    return null;
  }

  Future<void> _showReminderDialog(
    CareReminder reminder,
    String dueKey, {
    bool checkNextAfterDismiss = true,
  }) async {
    _visibleReminderKey = dueKey;
    _shownDueKeys.add(dueKey);

    final navigatorContext = rootNavigatorKey.currentContext;
    if (!mounted || navigatorContext == null) {
      _visibleReminderKey = null;
      return;
    }

    await showDialog<void>(
      context: navigatorContext,
      builder: (context) {
        final l10n = AppLocalizations.of(context);

        return AlertDialog(
          title: Text('${reminder.petName} · ${reminder.typeLabel}'),
          content: Text(
            reminder.note.isEmpty
                ? reminder.title
                : '${reminder.title}\n${reminder.note}',
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.careReminderPermissionDeniedAction),
            ),
          ],
        );
      },
    );

    _visibleReminderKey = null;
    if (mounted && checkNextAfterDismiss) {
      await _checkDueReminders();
    }
  }

  DateTime? _currentDueAt(CareReminder reminder, DateTime now) {
    if (reminder.reminderStrength != 'weak') {
      return null;
    }

    final scheduledAt = reminder.scheduledAt;

    return switch (reminder.recurrenceRule) {
      'daily' => DateTime(
        now.year,
        now.month,
        now.day,
        scheduledAt.hour,
        scheduledAt.minute,
      ),
      'weekly' when scheduledAt.weekday == now.weekday => DateTime(
        now.year,
        now.month,
        now.day,
        scheduledAt.hour,
        scheduledAt.minute,
      ),
      'monthly' when scheduledAt.day == now.day => DateTime(
        now.year,
        now.month,
        now.day,
        scheduledAt.hour,
        scheduledAt.minute,
      ),
      'yearly'
          when scheduledAt.month == now.month && scheduledAt.day == now.day =>
        DateTime(
          now.year,
          now.month,
          now.day,
          scheduledAt.hour,
          scheduledAt.minute,
        ),
      'once' => scheduledAt,
      _ => null,
    };
  }

  bool _isDueNow(DateTime dueAt, DateTime now) {
    if (dueAt.isBefore(_startedAt)) {
      return false;
    }

    final elapsed = now.difference(dueAt);
    return !elapsed.isNegative && elapsed <= _dueWindow;
  }
}

class _AlarmRingListener extends StatefulWidget {
  const _AlarmRingListener({required this.child});

  final Widget child;

  @override
  State<_AlarmRingListener> createState() => _AlarmRingListenerState();
}

class _AlarmRingListenerState extends State<_AlarmRingListener> {
  StreamSubscription<dynamic>? _ringingSubscription;
  int? _visibleAlarmId;

  @override
  void initState() {
    super.initState();
    _ringingSubscription = Alarm.ringing.listen(_handleRingingAlarms);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _handleRingingAlarms(Alarm.ringing.value);
    });
  }

  @override
  void dispose() {
    _ringingSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }

  Future<void> _handleRingingAlarms(dynamic ringingAlarms) async {
    final alarms = ringingAlarms.alarms as Set<AlarmSettings>;
    if (!mounted || _visibleAlarmId != null || alarms.isEmpty) {
      return;
    }

    final alarm = alarms.first;
    _visibleAlarmId = alarm.id;

    final navigatorContext = rootNavigatorKey.currentContext;
    if (!mounted || navigatorContext == null) {
      _visibleAlarmId = null;
      return;
    }

    await showDialog<void>(
      context: navigatorContext,
      barrierDismissible: false,
      builder: (context) {
        final l10n = AppLocalizations.of(context);

        return AlertDialog(
          title: Text(alarm.notificationSettings.title),
          content: Text(alarm.notificationSettings.body),
          actions: [
            TextButton.icon(
              onPressed: () async {
                final snoozedAlarm = alarm.copyWith(
                  dateTime: DateTime.now().add(const Duration(minutes: 5)),
                );
                await Alarm.stop(alarm.id);
                await Alarm.set(alarmSettings: snoozedAlarm);
                if (context.mounted) {
                  Navigator.of(context).pop();
                }
              },
              icon: const Icon(Icons.snooze),
              label: Text(l10n.snoozeReminder),
            ),
            FilledButton.icon(
              onPressed: () async {
                await Alarm.stop(alarm.id);
                if (context.mounted) {
                  Navigator.of(context).pop();
                }
              },
              icon: const Icon(Icons.alarm_off),
              label: Text(l10n.stopAlarm),
            ),
          ],
        );
      },
    );

    _visibleAlarmId = null;
    if (mounted) {
      _handleRingingAlarms(Alarm.ringing.value);
    }
  }
}
