import 'package:flutter/material.dart';

class AppToast {
  const AppToast._();

  static void success(BuildContext context, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}
