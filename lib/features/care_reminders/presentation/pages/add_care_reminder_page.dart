import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../routing/route_paths.dart';
import '../../../../theme/app_radius.dart';
import '../../../../theme/app_spacing.dart';
import '../../../../app/app_providers.dart';
import '../../../pets/domain/entities/pet.dart';
import '../../../pets/presentation/providers/pets_providers.dart';
import '../../application/use_cases/add_care_reminder_use_case.dart';
import '../providers/care_reminders_providers.dart';

class AddCareReminderPage extends ConsumerStatefulWidget {
  const AddCareReminderPage({super.key});

  @override
  ConsumerState<AddCareReminderPage> createState() =>
      _AddCareReminderPageState();
}

class _AddCareReminderPageState extends ConsumerState<AddCareReminderPage> {
  final _formKey = GlobalKey<FormState>();
  final _contentController = TextEditingController();
  final _noteController = TextEditingController();
  final _petListenable = ValueNotifier<String?>(null);

  String? _petId;
  var _typeKey = 'medicine';
  var _reminderStrength = 'weak';
  late DateTime _scheduledDate;
  late TimeOfDay _scheduledTime;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    _scheduledDate = DateTime(tomorrow.year, tomorrow.month, tomorrow.day);
    _scheduledTime = const TimeOfDay(hour: 9, minute: 0);
  }

  @override
  void dispose() {
    _petListenable.dispose();
    _contentController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final pets = ref.watch(petsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.careReminderTitle)),
      body: SafeArea(
        child: pets.when(
          data: (items) {
            if (items.isEmpty) {
              return _NoPetsState(
                onAddPet: () => context.push(RoutePaths.addPet),
              );
            }

            _petId ??= items.first.id;
            _petListenable.value ??= _petId;

            return GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
              child: Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  children: [
                    LayoutBuilder(
                      builder: (context, constraints) {
                        return DropdownButtonFormField2<String>(
                          valueListenable: _petListenable,
                          isExpanded: true,
                          decoration: InputDecoration(
                            labelText: l10n.careReminderPetLabel,
                          ),
                          buttonStyleData: const FormFieldButtonStyleData(
                            padding: EdgeInsets.only(right: AppSpacing.sm),
                          ),
                          iconStyleData: const IconStyleData(
                            icon: Icon(Icons.keyboard_arrow_down),
                          ),
                          dropdownStyleData: DropdownStyleData(
                            width: constraints.maxWidth,
                            maxHeight: 280,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(AppRadius.md),
                            ),
                          ),
                          selectedItemBuilder: (context) {
                            return [
                              for (final pet in items)
                                Align(
                                  alignment: AlignmentDirectional.centerStart,
                                  child: Text(
                                    pet.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                            ];
                          },
                          items: [
                            for (final pet in items)
                              DropdownItem(
                                value: pet.id,
                                child: Text(
                                  pet.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                          ],
                          validator: (value) => value == null
                              ? l10n.careReminderPetRequired
                              : null,
                          onChanged: (value) {
                            _petListenable.value = value;
                            setState(() => _petId = value);
                          },
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      l10n.careReminderTypeTitle,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      children: [
                        for (final type in _careTypes(l10n))
                          ChoiceChip(
                            selected: _typeKey == type.key,
                            avatar: Icon(type.icon, size: 18),
                            label: Text(type.label),
                            onSelected: (_) => setState(() {
                              _typeKey = type.key;
                              if (_contentController.text.trim().isEmpty) {
                                _contentController.text = type.label;
                              }
                            }),
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    TextFormField(
                      controller: _contentController,
                      decoration: InputDecoration(
                        labelText: l10n.careReminderContentLabel,
                        hintText: l10n.careReminderContentHint,
                      ),
                      textInputAction: TextInputAction.next,
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? l10n.careReminderContentRequired
                          : null,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _pickDate,
                            icon: const Icon(Icons.calendar_today),
                            label: Text(_dateLabel(_scheduledDate)),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _pickTime,
                            icon: const Icon(Icons.schedule),
                            label: Text(_scheduledTime.format(context)),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      l10n.careReminderStrengthTitle,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    SegmentedButton<String>(
                      segments: [
                        ButtonSegment(
                          value: 'weak',
                          icon: const Icon(Icons.notifications_outlined),
                          label: Text(l10n.careReminderStrengthWeak),
                        ),
                        ButtonSegment(
                          value: 'strong',
                          icon: const Icon(Icons.alarm),
                          label: Text(l10n.careReminderStrengthStrong),
                        ),
                      ],
                      selected: {_reminderStrength},
                      onSelectionChanged: (selection) {
                        setState(() {
                          _reminderStrength = selection.first;
                        });
                      },
                    ),
                    const SizedBox(height: AppSpacing.md),
                    SizedBox(
                      height: 120,
                      child: TextFormField(
                        controller: _noteController,
                        expands: true,
                        maxLines: null,
                        minLines: null,
                        textAlignVertical: TextAlignVertical.top,
                        keyboardType: TextInputType.multiline,
                        decoration: InputDecoration(
                          alignLabelWithHint: true,
                          labelText: l10n.careReminderNoteLabel,
                          hintText: l10n.careReminderNoteHint,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppRadius.md),
                          ),
                        ),
                        textInputAction: TextInputAction.newline,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    FilledButton.icon(
                      onPressed: _isSaving ? null : () => _submit(items),
                      icon: _isSaving
                          ? const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.check),
                      label: Text(l10n.save),
                    ),
                  ],
                ),
              ),
            );
          },
          error: (error, stackTrace) =>
              Center(child: Text(l10n.loadFailed(error.toString()))),
          loading: () => const Center(child: CircularProgressIndicator()),
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _scheduledDate,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(now.year + 3),
    );

    if (picked != null) {
      setState(() => _scheduledDate = picked);
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _scheduledTime,
    );

    if (picked != null) {
      setState(() => _scheduledTime = picked);
    }
  }

  Future<void> _submit(List<Pet> pets) async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final selectedPet = pets.firstWhere((pet) => pet.id == _petId);
    final l10n = AppLocalizations.of(context);
    final type = _careTypes(l10n).firstWhere((type) => type.key == _typeKey);
    final scheduledAt = DateTime(
      _scheduledDate.year,
      _scheduledDate.month,
      _scheduledDate.day,
      _scheduledTime.hour,
      _scheduledTime.minute,
    );

    setState(() => _isSaving = true);

    try {
      await ref
          .read(addCareReminderUseCaseProvider)
          .call(
            AddCareReminderInput(
              petId: selectedPet.id,
              petName: selectedPet.name,
              typeKey: type.key,
              typeLabel: type.label,
              title: _contentController.text.trim(),
              note: _noteController.text.trim(),
              scheduledAt: scheduledAt,
              reminderStrength: _reminderStrength,
            ),
          );
      ref.invalidate(careRemindersProvider);

      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.careReminderSaveSuccess)));
        Navigator.of(context).pop();
      }
    } on CareReminderPermissionDeniedException {
      if (mounted) {
        FocusManager.instance.primaryFocus?.unfocus();
        await showDialog<void>(
          context: context,
          requestFocus: false,
          builder: (context) {
            return AlertDialog(
              title: Text(l10n.careReminderPermissionDeniedTitle),
              content: Text(l10n.careReminderPermissionDeniedDescription),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l10n.careReminderPermissionDeniedAction),
                ),
                FilledButton(
                  onPressed: () async {
                    FocusManager.instance.primaryFocus?.unfocus();
                    Navigator.of(context).pop();
                    await ref
                        .read(careReminderNotificationSchedulerProvider)
                        .openWeakReminderPermissionSettings();
                  },
                  child: Text(l10n.careReminderPermissionSettingsAction),
                ),
              ],
            );
          },
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  String _dateLabel(DateTime value) {
    return '${value.year}-${value.month.toString().padLeft(2, '0')}-${value.day.toString().padLeft(2, '0')}';
  }

  List<_CareTypeOption> _careTypes(AppLocalizations l10n) {
    return [
      _CareTypeOption('medicine', l10n.careTypeMedicine, Icons.medication),
      _CareTypeOption('feeding', l10n.careTypeFeeding, Icons.restaurant),
      _CareTypeOption(
        'deworming',
        l10n.careTypeDeworming,
        Icons.health_and_safety,
      ),
      _CareTypeOption('bath', l10n.careTypeBath, Icons.shower),
      _CareTypeOption('vaccine', l10n.careTypeVaccine, Icons.vaccines),
      _CareTypeOption('weight', l10n.careTypeWeight, Icons.monitor_weight),
    ];
  }
}

class _NoPetsState extends StatelessWidget {
  const _NoPetsState({required this.onAddPet});

  final VoidCallback onAddPet;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: colorScheme.outlineVariant),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.pets, size: 40, color: colorScheme.primary),
              const SizedBox(height: AppSpacing.md),
              Text(
                l10n.careReminderNoPetsTitle,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                l10n.careReminderNoPetsDescription,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              FilledButton.icon(
                onPressed: onAddPet,
                icon: const Icon(Icons.add),
                label: Text(l10n.careReminderAddPetAction),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CareTypeOption {
  const _CareTypeOption(this.key, this.label, this.icon);

  final String key;
  final String label;
  final IconData icon;
}
