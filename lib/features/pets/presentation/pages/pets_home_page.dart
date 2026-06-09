import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../theme/app_spacing.dart';
import '../providers/pets_providers.dart';
import '../widgets/pet_card.dart';

class PetsHomePage extends ConsumerWidget {
  const PetsHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pets = ref.watch(petsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('宠记'),
        actions: [
          IconButton(
            tooltip: '添加宠物',
            onPressed: () {},
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: SafeArea(
        child: pets.when(
          data: (items) => ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              Text('今天的照护', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: AppSpacing.sm),
              Text(
                '记录喂食、驱虫、洗澡、疫苗和体重变化。',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.lg),
              for (final pet in items) ...[
                PetCard(pet: pet),
                const SizedBox(height: AppSpacing.sm),
              ],
            ],
          ),
          error: (error, stackTrace) => Center(child: Text('加载失败：$error')),
          loading: () => const Center(child: CircularProgressIndicator()),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.edit_note),
        label: const Text('记一笔'),
      ),
    );
  }
}
