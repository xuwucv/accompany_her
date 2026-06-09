import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/notifications/local_notification_service.dart';
import 'app.dart';
import 'app_provider_observer.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalNotificationService.instance.initialize();

  runApp(
    const ProviderScope(
      observers: [AppProviderObserver()],
      child: ChongjiApp(),
    ),
  );
}
