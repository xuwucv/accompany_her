enum LocalNotificationPermissionType {
  notification,
  exactAlarm,
  fullScreenIntent,
  batteryOptimization,
  autoStart,
}

class LocalNotificationPermissionStatus {
  const LocalNotificationPermissionStatus({
    required this.type,
    required this.isGranted,
    this.blocksScheduling = true,
  });

  final LocalNotificationPermissionType type;
  final bool isGranted;
  final bool blocksScheduling;
}
