import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../routing/route_paths.dart';
import '../../../../theme/app_radius.dart';
import '../../../../theme/app_spacing.dart';
import '../../../care_reminders/presentation/providers/care_reminders_providers.dart';
import '../../../care_reminders/presentation/widgets/care_reminder_card.dart';
import '../../../care_records/presentation/providers/care_records_providers.dart';
import '../../../care_records/presentation/widgets/care_record_card.dart';
import '../providers/pets_providers.dart';
import '../widgets/pet_card.dart';

class PetsHomePage extends ConsumerWidget {
  const PetsHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final pets = ref.watch(petsProvider);
    final careRecords = ref.watch(careRecordsProvider);
    final careReminders = ref.watch(careRemindersProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          IconButton(
            tooltip: l10n.addPetTooltip,
            onPressed: () => context.push(RoutePaths.addPet),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: SafeArea(
        child: pets.when(
          data: (items) => ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              Text(
                l10n.todayCareTitle,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                l10n.todayCareDescription,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.lg),
              if (items.isEmpty)
                _EmptyPetsState(onAddPet: () => context.push(RoutePaths.addPet))
              else
                for (final pet in items) ...[
                  PetCard(pet: pet),
                  const SizedBox(height: AppSpacing.sm),
                ],
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.careReminderPendingTitle,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => context.push(RoutePaths.addCareReminder),
                    icon: const Icon(Icons.add_alert),
                    label: Text(l10n.addReminder),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              careReminders.when(
                data: (reminders) {
                  if (reminders.isEmpty) {
                    return _EmptyCareRemindersState(
                      onAddReminder: () =>
                          context.push(RoutePaths.addCareReminder),
                    );
                  }

                  return Column(
                    children: [
                      for (final reminder in reminders.take(5)) ...[
                        CareReminderCard(reminder: reminder),
                        const SizedBox(height: AppSpacing.sm),
                      ],
                    ],
                  );
                },
                error: (error, stackTrace) =>
                    Text(l10n.loadFailed(error.toString())),
                loading: () => const Padding(
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.careRecordHistoryTitle,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => context.push(RoutePaths.addCareRecord),
                    icon: const Icon(Icons.edit_note),
                    label: Text(l10n.quickRecord),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              careRecords.when(
                data: (records) {
                  if (records.isEmpty) {
                    return const _EmptyCareRecordsState();
                  }

                  return Column(
                    children: [
                      for (final record in records.take(5)) ...[
                        CareRecordCard(record: record),
                        const SizedBox(height: AppSpacing.sm),
                      ],
                    ],
                  );
                },
                error: (error, stackTrace) =>
                    Text(l10n.loadFailed(error.toString())),
                loading: () => const Padding(
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ),
            ],
          ),
          error: (error, stackTrace) =>
              Center(child: Text(l10n.loadFailed(error.toString()))),
          loading: () => const Center(child: CircularProgressIndicator()),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(RoutePaths.addCareReminder),
        icon: const Icon(Icons.add_alert),
        label: Text(l10n.addReminder),
      ),
    );
  }
}

class _EmptyCareRemindersState extends StatelessWidget {
  const _EmptyCareRemindersState({required this.onAddReminder});

  final VoidCallback onAddReminder;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.add_alert, color: colorScheme.primary),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.emptyCareRemindersTitle,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  l10n.emptyCareRemindersDescription,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                OutlinedButton.icon(
                  onPressed: onAddReminder,
                  icon: const Icon(Icons.add_alert),
                  label: Text(l10n.addReminder),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyCareRecordsState extends StatelessWidget {
  const _EmptyCareRecordsState();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.edit_note, color: colorScheme.primary),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.emptyCareRecordsTitle,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  l10n.emptyCareRecordsDescription,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyPetsState extends StatelessWidget {
  const _EmptyPetsState({required this.onAddPet});

  final VoidCallback onAddPet;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        children: [
          Icon(Icons.pets, size: 40, color: colorScheme.primary),
          const SizedBox(height: AppSpacing.md),
          Text(
            l10n.emptyPetsTitle,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            l10n.emptyPetsDescription,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          FilledButton.icon(
            onPressed: onAddPet,
            icon: const Icon(Icons.add),
            label: Text(l10n.addPetTooltip),
          ),
        ],
      ),
    );
  }
}
