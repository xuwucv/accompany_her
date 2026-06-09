import 'package:flutter/foundation.dart';

abstract final class AppLogger {
  static void error(String message, {Object? error, StackTrace? stackTrace}) {
    debugPrint('[error] $message');
    if (error != null) {
      debugPrint('  error: $error');
    }
    if (stackTrace != null) {
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
