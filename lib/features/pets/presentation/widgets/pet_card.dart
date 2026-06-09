import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../theme/app_radius.dart';
import '../../../../theme/app_spacing.dart';
import '../../domain/entities/pet.dart';
import '../formatters/pet_age_formatter.dart';

class PetCard extends StatelessWidget {
  const PetCard({required this.pet, super.key});

  final Pet pet;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final speciesLabel = _speciesLabel(l10n, pet.speciesKey);
    final speciesColor = _speciesColor(colorScheme, pet.speciesKey);
    final petDescription = [
      if (pet.kind.isNotEmpty) pet.kind,
      formatPetAge(pet, l10n),
    ].join(' · ');

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.06),
            offset: const Offset(0, 8),
            blurRadius: 20,
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: speciesColor.withValues(alpha: 0.10),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(96),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _PetAvatar(
                      pet: pet,
                      color: speciesColor,
                      fallbackIcon: _avatarIcon(pet.avatarKey),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            pet.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            petDescription,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: colorScheme.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    _SpeciesBadge(
                      label: speciesLabel,
                      color: speciesColor,
                      textColor: colorScheme.onPrimary,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.notifications_active_outlined,
                        size: 18,
                        color: speciesColor,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          pet.nextCareLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: colorScheme.onSurface,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _avatarIcon(String avatarKey) {
    return switch (avatarKey) {
      'cat' => Icons.pets,
      'dog' => Icons.cruelty_free,
      'bird' => Icons.flutter_dash,
      'rabbit' => Icons.eco,
      _ => Icons.pets,
    };
  }

  Color _speciesColor(ColorScheme colorScheme, String speciesKey) {
    return switch (speciesKey) {
      'cat' => colorScheme.primary,
      'dog' => const Color(0xFF7A5B2E),
      _ => const Color(0xFF5F6F3E),
    };
  }

  String _speciesLabel(AppLocalizations l10n, String speciesKey) {
    return switch (speciesKey) {
      'cat' => l10n.catSpecies,
      'dog' => l10n.dogSpecies,
      'rabbit' => l10n.rabbitSpecies,
      'hamster' => l10n.hamsterSpecies,
      'bird' => l10n.birdSpecies,
      'reptile' => l10n.reptileSpecies,
      'aquatic' => l10n.aquaticSpecies,
      _ => l10n.otherSpecies,
    };
  }
}

class _PetAvatar extends StatelessWidget {
  const _PetAvatar({
    required this.pet,
    required this.color,
    required this.fallbackIcon,
  });

  final Pet pet;
  final Color color;
  final IconData fallbackIcon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: 64,
      height: 64,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        clipBehavior: Clip.antiAlias,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 180),
          child: pet.avatarBytes == null
              ? Icon(
                  fallbackIcon,
                  key: ValueKey(pet.avatarKey),
                  color: color,
                  size: 30,
                )
              : Image.memory(
                  pet.avatarBytes!,
                  key: ValueKey(pet.id),
                  fit: BoxFit.cover,
                ),
        ),
      ),
    );
  }
}

class _SpeciesBadge extends StatelessWidget {
  const _SpeciesBadge({
    required this.label,
    required this.color,
    required this.textColor,
  });

  final String label;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 32),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.auto_awesome, size: 14, color: textColor),
          const SizedBox(width: AppSpacing.xs),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
