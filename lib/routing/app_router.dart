import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/care_reminders/presentation/pages/add_care_reminder_page.dart';
import '../features/care_reminders/domain/entities/care_reminder.dart';
import '../features/care_records/presentation/pages/add_care_record_page.dart';
import '../features/pets/presentation/pages/pets_home_page.dart';
import '../features/pets/presentation/pages/add_pet_page.dart';
import 'route_paths.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: RoutePaths.home,
    routes: [
      GoRoute(
        path: RoutePaths.home,
        builder: (context, state) => const PetsHomePage(),
      ),
      GoRoute(
        path: RoutePaths.addPet,
        builder: (context, state) => const AddPetPage(),
      ),
      GoRoute(
        path: RoutePaths.addCareRecord,
        builder: (context, state) => const AddCareRecordPage(),
      ),
      GoRoute(
        path: RoutePaths.addCareReminder,
        builder: (context, state) => const AddCareReminderPage(),
      ),
      GoRoute(
        path: RoutePaths.editCareReminder,
        builder: (context, state) {
          return AddCareReminderPage(
            initialReminder: state.extra as CareReminder?,
          );
        },
      ),
    ],
  );
});
