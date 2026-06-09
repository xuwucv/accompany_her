import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../theme/app_duration.dart';
import '../../../../theme/app_radius.dart';
import '../../../../theme/app_spacing.dart';
import '../../application/use_cases/add_pet_use_case.dart';
import '../providers/pets_providers.dart';

class AddPetPage extends ConsumerStatefulWidget {
  const AddPetPage({super.key});

  @override
  ConsumerState<AddPetPage> createState() => _AddPetPageState();
}

class _AddPetPageState extends ConsumerState<AddPetPage> {
  static const _stepsCount = 5;

  final _pageController = PageController();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _nextCareController = TextEditingController();

  var _stepIndex = 0;
  var _avatarKey = 'pet';
  var _speciesKey = 'cat';
  var _breedKey = 'britishShorthair';
  Uint8List? _avatarBytes;
  bool _isPickingImage = false;
  bool _isSaving = false;
  String? _errorText;

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    _ageController.dispose();
    _nextCareController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final progress = (_stepIndex + 1) / _stepsCount;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.addPetTitle)),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.sm,
                AppSpacing.md,
                0,
              ),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: progress),
                duration: AppDuration.normal,
                builder: (context, value, child) {
                  return LinearProgressIndicator(value: value);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.sm,
                AppSpacing.md,
                0,
              ),
              child: Row(
                children: [
                  Text(
                    l10n.stepProgress(_stepIndex + 1, _stepsCount),
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const Spacer(),
                  AnimatedSwitcher(
                    duration: AppDuration.normal,
                    child: Text(
                      _stepTitle,
                      key: ValueKey(_stepTitle),
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _AvatarStep(
                    avatarBytes: _avatarBytes,
                    isPickingImage: _isPickingImage,
                    onPickImage: _pickAvatarImage,
                  ),
                  _TextStep(
                    title: l10n.petNameStepTitle,
                    subtitle: l10n.petNameStepSubtitle,
                    controller: _nameController,
                    labelText: l10n.petNameLabel,
                    hintText: l10n.petNameHint,
                    autofocus: true,
                    onSubmitted: (_) => _next(),
                  ),
                  _KindStep(
                    selectedSpeciesKey: _speciesKey,
                    selectedBreedKey: _breedKey,
                    onSpeciesSelected: (value) {
                      setState(() {
                        _speciesKey = value;
                        _breedKey = _defaultBreedKey(value);
                        _errorText = null;
                      });
                    },
                    onBreedSelected: (value) {
                      setState(() {
                        _breedKey = value;
                        _errorText = null;
                      });
                    },
                  ),
                  _TextStep(
                    title: l10n.petAgeStepTitle,
                    subtitle: l10n.petAgeStepSubtitle,
                    controller: _ageController,
                    labelText: l10n.petAgeLabel,
                    hintText: l10n.petAgeHint,
                    onSubmitted: (_) => _next(),
                  ),
                  _TextStep(
                    title: l10n.nextCareStepTitle,
                    subtitle: l10n.nextCareStepSubtitle,
                    controller: _nextCareController,
                    labelText: l10n.nextCareLabel,
                    hintText: l10n.nextCareHint,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _submit(),
                  ),
                ],
              ),
            ),
            AnimatedSwitcher(
              duration: AppDuration.normal,
              child: _errorText == null
                  ? const SizedBox(height: AppSpacing.md)
                  : Padding(
                      key: ValueKey(_errorText),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                      ),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          _errorText!,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ),
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: _stepIndex == 0 || _isSaving ? null : _back,
                    icon: const Icon(Icons.arrow_back),
                    label: Text(l10n.back),
                  ),
                  const Spacer(),
                  FilledButton.icon(
                    onPressed: _isSaving ? null : _primaryAction,
                    icon: _isSaving
                        ? const SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Icon(
                            _stepIndex == _stepsCount - 1
                                ? Icons.check
                                : Icons.arrow_forward,
                          ),
                    label: Text(
                      _stepIndex == _stepsCount - 1 ? l10n.save : l10n.next,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String get _stepTitle {
    final l10n = AppLocalizations.of(context);

    return switch (_stepIndex) {
      0 => l10n.avatarStepLabel,
      1 => l10n.nameStepLabel,
      2 => l10n.kindStepLabel,
      3 => l10n.ageStepLabel,
      _ => l10n.reminderStepLabel,
    };
  }

  void _primaryAction() {
    if (_stepIndex == _stepsCount - 1) {
      _submit();
    } else {
      _next();
    }
  }

  void _back() {
    setState(() {
      _stepIndex -= 1;
      _errorText = null;
    });
    _animateToStep();
  }

  void _next() {
    if (!_validateStep(_stepIndex)) {
      return;
    }

    setState(() {
      _stepIndex += 1;
      _errorText = null;
    });
    _animateToStep();
  }

  bool _validateStep(int stepIndex) {
    final l10n = AppLocalizations.of(context);
    final error = switch (stepIndex) {
      1 => _requiredError(_nameController.text, l10n.petNameRequired),
      2 => _breedKey.isEmpty ? l10n.petKindRequired : null,
      3 => _requiredError(_ageController.text, l10n.petAgeRequired),
      4 => _requiredError(_nextCareController.text, l10n.nextCareRequired),
      _ => null,
    };

    setState(() => _errorText = error);
    return error == null;
  }

  String? _requiredError(String value, String message) {
    return value.trim().isEmpty ? message : null;
  }

  void _animateToStep() {
    _pageController.animateToPage(
      _stepIndex,
      duration: AppDuration.normal,
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _submit() async {
    for (var index = 0; index < _stepsCount; index += 1) {
      if (!_validateStep(index)) {
        setState(() => _stepIndex = index);
        _animateToStep();
        return;
      }
    }

    setState(() => _isSaving = true);

    final input = AddPetInput(
      name: _nameController.text.trim(),
      speciesKey: _speciesKey,
      kind: _breedLabel(AppLocalizations.of(context), _breedKey),
      ageLabel: _ageController.text.trim(),
      nextCareLabel: _nextCareController.text.trim(),
      avatarKey: _avatarKey,
      avatarBytes: _avatarBytes,
    );

    try {
      await ref.read(addPetUseCaseProvider).call(input);
      ref.invalidate(petsProvider);

      if (mounted) {
        Navigator.of(context).pop();
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  Future<void> _pickAvatarImage() async {
    setState(() {
      _isPickingImage = true;
      _errorText = null;
    });

    try {
      final image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 512,
        imageQuality: 85,
      );

      if (image == null) {
        return;
      }

      final bytes = await image.readAsBytes();

      if (!mounted) {
        return;
      }

      setState(() {
        _avatarBytes = bytes;
        _avatarKey = 'uploaded';
      });
    } catch (_) {
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        setState(() => _errorText = l10n.avatarPickFailed);
      }
    } finally {
      if (mounted) {
        setState(() => _isPickingImage = false);
      }
    }
  }

  String _defaultBreedKey(String speciesKey) {
    return switch (speciesKey) {
      'dog' => 'corgi',
      'other' => 'hamster',
      _ => 'britishShorthair',
    };
  }

  String _breedLabel(AppLocalizations l10n, String breedKey) {
    return switch (breedKey) {
      'britishShorthair' => l10n.breedBritishShorthair,
      'americanShorthair' => l10n.breedAmericanShorthair,
      'ragdoll' => l10n.breedRagdoll,
      'orangeCat' => l10n.breedOrangeCat,
      'siamese' => l10n.breedSiamese,
      'otherCat' => l10n.breedOtherCat,
      'corgi' => l10n.breedCorgi,
      'goldenRetriever' => l10n.breedGoldenRetriever,
      'poodle' => l10n.breedPoodle,
      'shibaInu' => l10n.breedShibaInu,
      'borderCollie' => l10n.breedBorderCollie,
      'otherDog' => l10n.breedOtherDog,
      'hamster' => l10n.breedHamster,
      'rabbit' => l10n.breedRabbit,
      'bird' => l10n.breedBird,
      'turtle' => l10n.breedTurtle,
      'fish' => l10n.breedFish,
      _ => l10n.breedOtherPet,
    };
  }
}

class _AvatarStep extends StatelessWidget {
  const _AvatarStep({
    required this.avatarBytes,
    required this.isPickingImage,
    required this.onPickImage,
  });

  final Uint8List? avatarBytes;
  final bool isPickingImage;
  final VoidCallback onPickImage;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Text(
          l10n.avatarStepTitle,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          l10n.avatarStepSubtitle,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: AppSpacing.lg),
        _AvatarUploadPreview(
          avatarBytes: avatarBytes,
          isPickingImage: isPickingImage,
          onPickImage: onPickImage,
        ),
      ],
    );
  }
}

class _AvatarUploadPreview extends StatelessWidget {
  const _AvatarUploadPreview({
    required this.avatarBytes,
    required this.isPickingImage,
    required this.onPickImage,
  });

  final Uint8List? avatarBytes;
  final bool isPickingImage;
  final VoidCallback onPickImage;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    return AnimatedContainer(
      duration: AppDuration.normal,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: avatarBytes == null
            ? colorScheme.surfaceContainerHighest
            : colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(
          color: avatarBytes == null
              ? colorScheme.outlineVariant
              : colorScheme.primary,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: colorScheme.surface,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            clipBehavior: Clip.antiAlias,
            child: AnimatedSwitcher(
              duration: AppDuration.normal,
              child: avatarBytes == null
                  ? Icon(
                      Icons.add_photo_alternate,
                      key: const ValueKey('placeholder'),
                      color: colorScheme.onSurfaceVariant,
                      size: 32,
                    )
                  : Image.memory(
                      avatarBytes!,
                      key: const ValueKey('uploaded'),
                      fit: BoxFit.cover,
                    ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  avatarBytes == null ? l10n.uploadAvatar : l10n.avatarSelected,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  avatarBytes == null
                      ? l10n.defaultAvatarDescription
                      : l10n.avatarSelectedDescription,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          FilledButton.tonalIcon(
            onPressed: isPickingImage ? null : onPickImage,
            icon: isPickingImage
                ? const SizedBox.square(
                    dimension: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.photo_library),
            label: Text(avatarBytes == null ? l10n.upload : l10n.change),
          ),
        ],
      ),
    );
  }
}

class _KindStep extends StatelessWidget {
  const _KindStep({
    required this.selectedSpeciesKey,
    required this.selectedBreedKey,
    required this.onSpeciesSelected,
    required this.onBreedSelected,
  });

  final String selectedSpeciesKey;
  final String selectedBreedKey;
  final ValueChanged<String> onSpeciesSelected;
  final ValueChanged<String> onBreedSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final options = [
      _SpeciesOption('cat', Icons.pets, l10n.catSpecies),
      _SpeciesOption('dog', Icons.cruelty_free, l10n.dogSpecies),
      _SpeciesOption('other', Icons.eco, l10n.otherSpecies),
    ];

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Text(
          l10n.petKindStepTitle,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          l10n.petKindStepSubtitle,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: AppSpacing.xl),
        Text(
          l10n.petSpeciesTitle,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.md,
          children: [
            for (final option in options)
              _SpeciesOptionButton(
                option: option,
                selected: option.key == selectedSpeciesKey,
                onTap: () => onSpeciesSelected(option.key),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.xl),
        Text(
          l10n.petBreedTitle,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final option in _breedOptions(l10n, selectedSpeciesKey))
              ChoiceChip(
                selected: option.key == selectedBreedKey,
                label: Text(option.label),
                avatar: option.key == selectedBreedKey
                    ? const Icon(Icons.check, size: 18)
                    : null,
                onSelected: (_) => onBreedSelected(option.key),
              ),
          ],
        ),
      ],
    );
  }

  List<_BreedOption> _breedOptions(AppLocalizations l10n, String speciesKey) {
    return switch (speciesKey) {
      'dog' => [
        _BreedOption('corgi', l10n.breedCorgi),
        _BreedOption('goldenRetriever', l10n.breedGoldenRetriever),
        _BreedOption('poodle', l10n.breedPoodle),
        _BreedOption('shibaInu', l10n.breedShibaInu),
        _BreedOption('borderCollie', l10n.breedBorderCollie),
        _BreedOption('otherDog', l10n.breedOtherDog),
      ],
      'other' => [
        _BreedOption('hamster', l10n.breedHamster),
        _BreedOption('rabbit', l10n.breedRabbit),
        _BreedOption('bird', l10n.breedBird),
        _BreedOption('turtle', l10n.breedTurtle),
        _BreedOption('fish', l10n.breedFish),
        _BreedOption('otherPet', l10n.breedOtherPet),
      ],
      _ => [
        _BreedOption('britishShorthair', l10n.breedBritishShorthair),
        _BreedOption('americanShorthair', l10n.breedAmericanShorthair),
        _BreedOption('ragdoll', l10n.breedRagdoll),
        _BreedOption('orangeCat', l10n.breedOrangeCat),
        _BreedOption('siamese', l10n.breedSiamese),
        _BreedOption('otherCat', l10n.breedOtherCat),
      ],
    };
  }
}

class _SpeciesOptionButton extends StatelessWidget {
  const _SpeciesOptionButton({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final _SpeciesOption option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      selected: selected,
      label: l10n.selectSpeciesSemantics(option.label),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.md),
        onTap: onTap,
        child: AnimatedContainer(
          duration: AppDuration.normal,
          width: 104,
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: selected
                ? colorScheme.primaryContainer
                : colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(
              color: selected
                  ? colorScheme.primary
                  : colorScheme.outlineVariant,
              width: selected ? 2 : 1,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedScale(
                duration: AppDuration.normal,
                scale: selected ? 1.12 : 1,
                child: Icon(
                  option.icon,
                  size: 34,
                  color: selected
                      ? colorScheme.onPrimaryContainer
                      : colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(option.label),
            ],
          ),
        ),
      ),
    );
  }
}

class _TextStep extends StatelessWidget {
  const _TextStep({
    required this.title,
    required this.subtitle,
    required this.controller,
    required this.labelText,
    required this.hintText,
    required this.onSubmitted,
    this.autofocus = false,
    this.textInputAction = TextInputAction.next,
  });

  final String title;
  final String subtitle;
  final TextEditingController controller;
  final String labelText;
  final String hintText;
  final ValueChanged<String> onSubmitted;
  final bool autofocus;
  final TextInputAction textInputAction;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Text(title, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: AppSpacing.sm),
        Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: AppSpacing.xl),
        TextField(
          controller: controller,
          autofocus: autofocus,
          textInputAction: textInputAction,
          decoration: InputDecoration(labelText: labelText, hintText: hintText),
          onSubmitted: onSubmitted,
        ),
      ],
    );
  }
}

class _SpeciesOption {
  const _SpeciesOption(this.key, this.icon, this.label);

  final String key;
  final IconData icon;
  final String label;
}

class _BreedOption {
  const _BreedOption(this.key, this.label);

  final String key;
  final String label;
}
