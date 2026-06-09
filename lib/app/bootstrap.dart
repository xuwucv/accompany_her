import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'app_provider_observer.dart';

void bootstrap() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    const ProviderScope(
      observers: [AppProviderObserver()],
      child: ChongjiApp(),
    ),
  );
}
