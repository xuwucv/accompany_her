import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../routing/route_paths.dart';
import '../../../../theme/app_radius.dart';
import '../../../../theme/app_spacing.dart';
import '../../../care_reminders/presentation/providers/care_reminders_providers.dart';
import '../../../care_reminders/presentation/widgets/care_reminder_card.dart';
import '../../../care_reminders/domain/entities/care_reminder.dart';
import '../providers/pets_providers.dart';
import '../widgets/pet_card.dart';

class PetsHomePage extends ConsumerStatefulWidget {
  const PetsHomePage({super.key});

  @override
  ConsumerState<PetsHomePage> createState() => _PetsHomePageState();
}

class _PetsHomePageState extends ConsumerState<PetsHomePage> {
  static const _remindedPageSize = 5;

  final _scrollController = ScrollController();
  final _remindedReminders = <CareReminder>[];
  Object? _remindedError;
  var _isLoadingReminded = true;
  var _isLoadingMoreReminded = false;
  var _isClearingReminded = false;
  var _hasMoreReminded = true;
  var _showToTop = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
    Future.microtask(_loadInitialReminded);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_handleScroll)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final pets = ref.watch(petsProvider);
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
            controller: _scrollController,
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
                        CareReminderCard(
                          reminder: reminder,
                          onEdit: () => context.push(
                            RoutePaths.editCareReminder,
                            extra: reminder,
                          ),
                          onDelete: () =>
                              _confirmDeleteReminder(context, ref, reminder.id),
                        ),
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
                      l10n.careReminderRemindedTitle,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.clearRemindedCareReminders,
                    onPressed: _remindedReminders.isEmpty || _isClearingReminded
                        ? null
                        : _confirmClearReminded,
                    icon: _isClearingReminded
                        ? const SizedBox.square(
                            dimension: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.delete_sweep_outlined),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              _buildRemindedSection(context, l10n),
            ],
          ),
          error: (error, stackTrace) =>
              Center(child: Text(l10n.loadFailed(error.toString()))),
          loading: () => const Center(child: CircularProgressIndicator()),
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (_showToTop) ...[
            FloatingActionButton.small(
              heroTag: 'toTop',
              tooltip: l10n.toTop,
              onPressed: _scrollToTop,
              child: const Icon(Icons.keyboard_arrow_up),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
          FloatingActionButton.extended(
            heroTag: 'addReminder',
            onPressed: () => context.push(RoutePaths.addCareReminder),
            icon: const Icon(Icons.add_alert),
            label: Text(l10n.addReminder),
          ),
        ],
      ),
    );
  }

  Widget _buildRemindedSection(BuildContext context, AppLocalizations l10n) {
    if (_isLoadingReminded) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (_remindedError != null && _remindedReminders.isEmpty) {
      return Text(l10n.loadFailed(_remindedError.toString()));
    }

    if (_remindedReminders.isEmpty) {
      return const _EmptyRemindedRemindersState();
    }

    return Column(
      children: [
        for (final reminder in _remindedReminders) ...[
          CareReminderCard(reminder: reminder),
          const SizedBox(height: AppSpacing.sm),
        ],
        _RemindedListFooter(
          hasMore: _hasMoreReminded,
          isLoadingMore: _isLoadingMoreReminded,
          onLoadMore: _loadMoreReminded,
        ),
      ],
    );
  }

  Future<void> _loadInitialReminded() async {
    setState(() {
      _isLoadingReminded = true;
      _remindedError = null;
    });

    try {
      final reminders = await ref
          .read(getCareRemindersUseCaseProvider)
          .reminded(limit: _remindedPageSize);

      if (!mounted) {
        return;
      }

      setState(() {
        _remindedReminders
          ..clear()
          ..addAll(reminders);
        _hasMoreReminded = reminders.length == _remindedPageSize;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() => _remindedError = error);
    } finally {
      if (mounted) {
        setState(() => _isLoadingReminded = false);
      }
    }
  }

  Future<void> _loadMoreReminded() async {
    if (_isLoadingMoreReminded || !_hasMoreReminded || _isLoadingReminded) {
      return;
    }

    setState(() => _isLoadingMoreReminded = true);

    try {
      final reminders = await ref
          .read(getCareRemindersUseCaseProvider)
          .reminded(
            limit: _remindedPageSize,
            offset: _remindedReminders.length,
          );

      if (!mounted) {
        return;
      }

      setState(() {
        _remindedReminders.addAll(reminders);
        _hasMoreReminded = reminders.length == _remindedPageSize;
      });
    } finally {
      if (mounted) {
        setState(() => _isLoadingMoreReminded = false);
      }
    }
  }

  Future<void> _confirmClearReminded() async {
    final l10n = AppLocalizations.of(context);
    final shouldClear = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(l10n.clearRemindedCareRemindersTitle),
          content: Text(l10n.clearRemindedCareRemindersDescription),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(l10n.clear),
            ),
          ],
        );
      },
    );

    if (shouldClear != true) {
      return;
    }

    setState(() => _isClearingReminded = true);

    try {
      await ref.read(deleteCareReminderUseCaseProvider).reminded();
      ref.invalidate(remindedCareRemindersProvider);
      ref.invalidate(recentRemindedCareRemindersProvider);

      if (!mounted) {
        return;
      }

      setState(() {
        _remindedReminders.clear();
        _hasMoreReminded = false;
      });
    } finally {
      if (mounted) {
        setState(() => _isClearingReminded = false);
      }
    }
  }

  void _handleScroll() {
    if (!_scrollController.hasClients) {
      return;
    }

    final position = _scrollController.position;
    if (position.extentAfter < 240) {
      _loadMoreReminded();
    }

    final shouldShowToTop = position.pixels > 480;
    if (shouldShowToTop != _showToTop) {
      setState(() => _showToTop = shouldShowToTop);
    }
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _confirmDeleteReminder(
    BuildContext context,
    WidgetRef ref,
    String reminderId,
  ) async {
    final l10n = AppLocalizations.of(context);
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(l10n.deleteCareReminderTitle),
          content: Text(l10n.deleteCareReminderDescription),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(l10n.delete),
            ),
          ],
        );
      },
    );

    if (shouldDelete != true) {
      return;
    }

    await ref.read(deleteCareReminderUseCaseProvider).call(reminderId);
    ref.invalidate(careRemindersProvider);
    ref.invalidate(remindedCareRemindersProvider);
    ref.invalidate(recentRemindedCareRemindersProvider);
    await _loadInitialReminded();
  }
}

class _RemindedListFooter extends StatelessWidget {
  const _RemindedListFooter({
    required this.hasMore,
    required this.isLoadingMore,
    required this.onLoadMore,
  });

  final bool hasMore;
  final bool isLoadingMore;
  final VoidCallback onLoadMore;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    if (isLoadingMore) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (!hasMore) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Center(
          child: Text(
            l10n.noMoreRemindedCareReminders,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Center(
        child: TextButton(onPressed: onLoadMore, child: Text(l10n.loadMore)),
      ),
    );
  }
}

class _EmptyRemindedRemindersState extends StatelessWidget {
  const _EmptyRemindedRemindersState();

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
        children: [
          Icon(Icons.history, color: colorScheme.onSurfaceVariant),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              l10n.emptyRemindedCareRemindersDescription,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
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
