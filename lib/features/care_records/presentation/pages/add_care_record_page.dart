import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:go_router/go_router.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../routing/route_paths.dart';
import '../../../../theme/app_radius.dart';
import '../../../../theme/app_spacing.dart';
import '../../../pets/domain/entities/pet.dart';
import '../../../pets/presentation/providers/pets_providers.dart';
import '../../application/use_cases/add_care_record_use_case.dart';
import '../providers/care_records_providers.dart';

class AddCareRecordPage extends ConsumerStatefulWidget {
  const AddCareRecordPage({super.key});

  @override
  ConsumerState<AddCareRecordPage> createState() => _AddCareRecordPageState();
}

class _AddCareRecordPageState extends ConsumerState<AddCareRecordPage> {
  final _formKey = GlobalKey<FormState>();
  final _detailController = TextEditingController();
  final _noteController = TextEditingController();
  final _petListenable = ValueNotifier<String?>(null);

  String? _petId;
  var _typeKey = 'feeding';
  bool _isSaving = false;

  @override
  void dispose() {
    _petListenable.dispose();
    _detailController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final pets = ref.watch(petsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.careRecordTitle)),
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
                            labelText: l10n.careRecordPetLabel,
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
                          menuItemStyleData: const MenuItemStyleData(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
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
                          validator: (value) =>
                              value == null ? l10n.careRecordPetRequired : null,
                          onChanged: (value) {
                            _petListenable.value = value;
                            setState(() => _petId = value);
                          },
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      l10n.careRecordTypeTitle,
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
                            onSelected: (_) {
                              setState(() => _typeKey = type.key);
                            },
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    TextFormField(
                      controller: _detailController,
                      decoration: InputDecoration(
                        labelText: l10n.careRecordDetailLabel,
                        hintText: l10n.careRecordDetailHint,
                      ),
                      textInputAction: TextInputAction.next,
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? l10n.careRecordDetailRequired
                          : null,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    SizedBox(
                      height: 132,
                      child: TextFormField(
                        controller: _noteController,
                        expands: true,
                        maxLines: null,
                        minLines: null,
                        textAlignVertical: TextAlignVertical.top,
                        keyboardType: TextInputType.multiline,
                        decoration: InputDecoration(
                          alignLabelWithHint: true,
                          labelText: l10n.careRecordNoteLabel,
                          hintText: l10n.careRecordNoteHint,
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

  Future<void> _submit(List<Pet> pets) async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final selectedPet = pets.firstWhere((pet) => pet.id == _petId);
    final l10n = AppLocalizations.of(context);
    final type = _careTypes(l10n).firstWhere((type) => type.key == _typeKey);

    setState(() => _isSaving = true);

    try {
      await ref
          .read(addCareRecordUseCaseProvider)
          .call(
            AddCareRecordInput(
              petId: selectedPet.id,
              petName: selectedPet.name,
              typeKey: type.key,
              typeLabel: type.label,
              detailLabel: _detailController.text.trim(),
              note: _noteController.text.trim(),
              recordedAt: DateTime.now(),
            ),
          );
      ref.invalidate(careRecordsProvider);

      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.careRecordSaveSuccess)));
        Navigator.of(context).pop();
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  List<_CareTypeOption> _careTypes(AppLocalizations l10n) {
    return [
      _CareTypeOption('feeding', l10n.careTypeFeeding, Icons.restaurant),
      _CareTypeOption('deworming', l10n.careTypeDeworming, Icons.medication),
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
                l10n.careRecordNoPetsTitle,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                l10n.careRecordNoPetsDescription,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              FilledButton.icon(
                onPressed: onAddPet,
                icon: const Icon(Icons.add),
                label: Text(l10n.careRecordAddPetAction),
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
