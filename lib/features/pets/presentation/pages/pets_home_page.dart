import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../routing/route_paths.dart';
import '../../../../theme/app_spacing.dart';
import '../providers/pets_providers.dart';
import '../widgets/pet_card.dart';

class PetsHomePage extends ConsumerWidget {
  const PetsHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final pets = ref.watch(petsProvider);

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
              for (final pet in items) ...[
                PetCard(pet: pet),
                const SizedBox(height: AppSpacing.sm),
              ],
            ],
          ),
          error: (error, stackTrace) =>
              Center(child: Text(l10n.loadFailed(error.toString()))),
          loading: () => const Center(child: CircularProgressIndicator()),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.edit_note),
        label: Text(l10n.quickRecord),
      ),
    );
  }
}
