import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_cropper/image_cropper.dart';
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
  final _nextCareController = TextEditingController();

  var _stepIndex = 0;
  var _avatarKey = 'pet';
  var _speciesKey = 'cat';
  var _breedKey = 'britishShorthair';
  var _ageYears = 0;
  var _ageMonths = 6;
  Uint8List? _avatarBytes;
  bool _isPickingImage = false;
  bool _isSaving = false;
  String? _errorText;

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    _nextCareController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final progress = (_stepIndex + 1) / _stepsCount;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.addPetTitle)),
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: _dismissKeyboard,
        child: SafeArea(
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
                      onUseDefault: () {
                        setState(() {
                          _avatarKey = 'pet';
                          _avatarBytes = null;
                          _errorText = null;
                        });
                      },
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
                    _AgeStep(
                      title: l10n.petAgeStepTitle,
                      subtitle: l10n.petAgeStepSubtitle,
                      selectedYears: _ageYears,
                      selectedMonths: _ageMonths,
                      onYearsChanged: (value) {
                        setState(() {
                          _ageYears = value;
                          _errorText = null;
                        });
                      },
                      onMonthsChanged: (value) {
                        setState(() {
                          _ageMonths = value;
                          _errorText = null;
                        });
                      },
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
    _dismissKeyboard();

    if (_stepIndex == _stepsCount - 1) {
      _submit();
    } else {
      _next();
    }
  }

  void _back() {
    _dismissKeyboard();

    setState(() {
      _stepIndex -= 1;
      _errorText = null;
    });
    _animateToStep();
  }

  void _next() {
    _dismissKeyboard();

    if (!_validateStep(_stepIndex)) {
      return;
    }

    setState(() {
      _stepIndex += 1;
      _errorText = null;
    });
    _animateToStep();
  }

  void _dismissKeyboard() {
    FocusManager.instance.primaryFocus?.unfocus();
  }

  bool _validateStep(int stepIndex) {
    final l10n = AppLocalizations.of(context);
    final error = switch (stepIndex) {
      1 => _requiredError(_nameController.text, l10n.petNameRequired),
      2 => _breedKey.isEmpty ? l10n.petKindRequired : null,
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
      ageLabel: _ageLabel(AppLocalizations.of(context)),
      nextCareLabel: _noteLabel(AppLocalizations.of(context)),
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
    final l10n = AppLocalizations.of(context);
    final cropperContext = context;
    final colorScheme = Theme.of(context).colorScheme;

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

      if (!mounted || !cropperContext.mounted) {
        return;
      }

      final croppedImage = await ImageCropper().cropImage(
        sourcePath: image.path,
        maxWidth: 512,
        maxHeight: 512,
        compressQuality: 90,
        aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: l10n.cropAvatarTitle,
            toolbarColor: colorScheme.primary,
            toolbarWidgetColor: colorScheme.onPrimary,
            backgroundColor: colorScheme.surface,
            activeControlsWidgetColor: colorScheme.primary,
            cropFrameColor: colorScheme.primary,
            cropGridColor: colorScheme.primary.withValues(alpha: 0.45),
            statusBarLight: false,
            navBarLight: true,
            lockAspectRatio: true,
            initAspectRatio: CropAspectRatioPreset.square,
            aspectRatioPresets: const [CropAspectRatioPreset.square],
          ),
          IOSUiSettings(
            title: l10n.cropAvatarTitle,
            doneButtonTitle: l10n.cropDone,
            cancelButtonTitle: l10n.cropCancel,
            aspectRatioLockEnabled: true,
            resetAspectRatioEnabled: false,
            aspectRatioPickerButtonHidden: true,
            aspectRatioPresets: const [CropAspectRatioPreset.square],
          ),
          WebUiSettings(
            context: cropperContext,
            size: const CropperSize(width: 420, height: 420),
          ),
        ],
      );

      if (croppedImage == null) {
        return;
      }

      final bytes = await croppedImage.readAsBytes();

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
      'rabbit' => 'dwarfRabbit',
      'hamster' => 'syrianHamster',
      'bird' => 'budgie',
      'reptile' => 'turtle',
      'aquatic' => 'goldfish',
      'other' => 'otherPet',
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
      'maineCoon' => l10n.breedMaineCoon,
      'persian' => l10n.breedPersian,
      'sphynx' => l10n.breedSphynx,
      'devonRex' => l10n.breedDevonRex,
      'norwegianForest' => l10n.breedNorwegianForest,
      'mixedCat' => l10n.breedMixedCat,
      'otherCat' => l10n.breedOtherCat,
      'corgi' => l10n.breedCorgi,
      'goldenRetriever' => l10n.breedGoldenRetriever,
      'poodle' => l10n.breedPoodle,
      'shibaInu' => l10n.breedShibaInu,
      'borderCollie' => l10n.breedBorderCollie,
      'labrador' => l10n.breedLabrador,
      'husky' => l10n.breedHusky,
      'samoyed' => l10n.breedSamoyed,
      'pomeranian' => l10n.breedPomeranian,
      'frenchBulldog' => l10n.breedFrenchBulldog,
      'germanShepherd' => l10n.breedGermanShepherd,
      'mixedDog' => l10n.breedMixedDog,
      'otherDog' => l10n.breedOtherDog,
      'dwarfRabbit' => l10n.breedDwarfRabbit,
      'lopRabbit' => l10n.breedLopRabbit,
      'angoraRabbit' => l10n.breedAngoraRabbit,
      'lionheadRabbit' => l10n.breedLionheadRabbit,
      'dutchRabbit' => l10n.breedDutchRabbit,
      'otherRabbit' => l10n.breedOtherRabbit,
      'syrianHamster' => l10n.breedSyrianHamster,
      'dwarfHamster' => l10n.breedDwarfHamster,
      'roborovskiHamster' => l10n.breedRoborovskiHamster,
      'chineseHamster' => l10n.breedChineseHamster,
      'otherHamster' => l10n.breedOtherHamster,
      'budgie' => l10n.breedBudgie,
      'cockatiel' => l10n.breedCockatiel,
      'lovebird' => l10n.breedLovebird,
      'parrot' => l10n.breedParrot,
      'canary' => l10n.breedCanary,
      'finch' => l10n.breedFinch,
      'otherBird' => l10n.breedOtherBird,
      'turtle' => l10n.breedTurtle,
      'lizard' => l10n.breedLizard,
      'gecko' => l10n.breedGecko,
      'snake' => l10n.breedSnake,
      'beardedDragon' => l10n.breedBeardedDragon,
      'otherReptile' => l10n.breedOtherReptile,
      'goldfish' => l10n.breedGoldfish,
      'betta' => l10n.breedBetta,
      'guppy' => l10n.breedGuppy,
      'koi' => l10n.breedKoi,
      'shrimp' => l10n.breedShrimp,
      'otherAquatic' => l10n.breedOtherAquatic,
      'ferret' => l10n.breedFerret,
      'hedgehog' => l10n.breedHedgehog,
      'chinchilla' => l10n.breedChinchilla,
      'guineaPig' => l10n.breedGuineaPig,
      _ => l10n.breedOtherPet,
    };
  }

  String _ageLabel(AppLocalizations l10n) {
    if (_ageYears == 0 && _ageMonths == 0) {
      return l10n.ageLessThanOneMonth;
    }

    if (_ageYears == 0) {
      return l10n.ageMonthsOnly(_ageMonths);
    }

    if (_ageMonths == 0) {
      return l10n.ageYearsOnly(_ageYears);
    }

    return l10n.ageYearsMonths(_ageYears, _ageMonths);
  }

  String _noteLabel(AppLocalizations l10n) {
    final note = _nextCareController.text.trim();
    return note.isEmpty ? l10n.noPetNote : note;
  }
}

class _AvatarStep extends StatelessWidget {
  const _AvatarStep({
    required this.avatarBytes,
    required this.isPickingImage,
    required this.onPickImage,
    required this.onUseDefault,
  });

  final Uint8List? avatarBytes;
  final bool isPickingImage;
  final VoidCallback onPickImage;
  final VoidCallback onUseDefault;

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
          onUseDefault: onUseDefault,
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
    required this.onUseDefault,
  });

  final Uint8List? avatarBytes;
  final bool isPickingImage;
  final VoidCallback onPickImage;
  final VoidCallback onUseDefault;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _AvatarChoiceCard(
            selected: avatarBytes != null,
            onTap: isPickingImage ? null : onPickImage,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 76,
                  height: 76,
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: AnimatedSwitcher(
                    duration: AppDuration.normal,
                    child: avatarBytes == null
                        ? Icon(
                            Icons.photo_camera_outlined,
                            key: const ValueKey('camera'),
                            color: colorScheme.primary,
                            size: 32,
                          )
                        : Image.memory(
                            avatarBytes!,
                            key: const ValueKey('uploaded'),
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  avatarBytes == null ? l10n.uploadPhoto : l10n.change,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (isPickingImage) ...[
                  const SizedBox(height: AppSpacing.sm),
                  const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: _AvatarChoiceCard(
            selected: avatarBytes == null,
            onTap: onUseDefault,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FaIcon(
                  FontAwesomeIcons.paw,
                  size: 72,
                  color: colorScheme.primary,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  l10n.useDefaultAvatar,
                  textAlign: TextAlign.center,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _AvatarChoiceCard extends StatelessWidget {
  const _AvatarChoiceCard({
    required this.selected,
    required this.onTap,
    required this.child,
  });

  final bool selected;
  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.lg),
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppDuration.normal,
        curve: Curves.easeOutCubic,
        height: 188,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: selected
              ? colorScheme.primary.withValues(alpha: 0.06)
              : colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
            color: selected ? colorScheme.primary : colorScheme.outlineVariant,
            width: selected ? 1.6 : 1,
          ),
        ),
        child: child,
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
      _SpeciesOption('cat', FontAwesomeIcons.cat, l10n.catSpecies),
      _SpeciesOption('dog', FontAwesomeIcons.dog, l10n.dogSpecies),
      _SpeciesOption('rabbit', FontAwesomeIcons.paw, l10n.rabbitSpecies),
      _SpeciesOption('hamster', FontAwesomeIcons.otter, l10n.hamsterSpecies),
      _SpeciesOption('bird', FontAwesomeIcons.dove, l10n.birdSpecies),
      _SpeciesOption('reptile', FontAwesomeIcons.dragon, l10n.reptileSpecies),
      _SpeciesOption('aquatic', FontAwesomeIcons.fish, l10n.aquaticSpecies),
      _SpeciesOption('other', FontAwesomeIcons.paw, l10n.otherSpecies),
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
        GridView.builder(
          itemCount: options.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: AppSpacing.sm,
            mainAxisSpacing: AppSpacing.sm,
            mainAxisExtent: 96,
          ),
          itemBuilder: (context, index) {
            final option = options[index];

            return _SpeciesOptionButton(
              option: option,
              selected: option.key == selectedSpeciesKey,
              onTap: () => onSpeciesSelected(option.key),
            );
          },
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
        _BreedOption('labrador', l10n.breedLabrador),
        _BreedOption('husky', l10n.breedHusky),
        _BreedOption('samoyed', l10n.breedSamoyed),
        _BreedOption('pomeranian', l10n.breedPomeranian),
        _BreedOption('frenchBulldog', l10n.breedFrenchBulldog),
        _BreedOption('germanShepherd', l10n.breedGermanShepherd),
        _BreedOption('mixedDog', l10n.breedMixedDog),
        _BreedOption('otherDog', l10n.breedOtherDog),
      ],
      'rabbit' => [
        _BreedOption('dwarfRabbit', l10n.breedDwarfRabbit),
        _BreedOption('lopRabbit', l10n.breedLopRabbit),
        _BreedOption('angoraRabbit', l10n.breedAngoraRabbit),
        _BreedOption('lionheadRabbit', l10n.breedLionheadRabbit),
        _BreedOption('dutchRabbit', l10n.breedDutchRabbit),
        _BreedOption('otherRabbit', l10n.breedOtherRabbit),
      ],
      'hamster' => [
        _BreedOption('syrianHamster', l10n.breedSyrianHamster),
        _BreedOption('dwarfHamster', l10n.breedDwarfHamster),
        _BreedOption('roborovskiHamster', l10n.breedRoborovskiHamster),
        _BreedOption('chineseHamster', l10n.breedChineseHamster),
        _BreedOption('otherHamster', l10n.breedOtherHamster),
      ],
      'bird' => [
        _BreedOption('budgie', l10n.breedBudgie),
        _BreedOption('cockatiel', l10n.breedCockatiel),
        _BreedOption('lovebird', l10n.breedLovebird),
        _BreedOption('parrot', l10n.breedParrot),
        _BreedOption('canary', l10n.breedCanary),
        _BreedOption('finch', l10n.breedFinch),
        _BreedOption('otherBird', l10n.breedOtherBird),
      ],
      'reptile' => [
        _BreedOption('turtle', l10n.breedTurtle),
        _BreedOption('lizard', l10n.breedLizard),
        _BreedOption('gecko', l10n.breedGecko),
        _BreedOption('snake', l10n.breedSnake),
        _BreedOption('beardedDragon', l10n.breedBeardedDragon),
        _BreedOption('otherReptile', l10n.breedOtherReptile),
      ],
      'aquatic' => [
        _BreedOption('goldfish', l10n.breedGoldfish),
        _BreedOption('betta', l10n.breedBetta),
        _BreedOption('guppy', l10n.breedGuppy),
        _BreedOption('koi', l10n.breedKoi),
        _BreedOption('shrimp', l10n.breedShrimp),
        _BreedOption('otherAquatic', l10n.breedOtherAquatic),
      ],
      'other' => [
        _BreedOption('ferret', l10n.breedFerret),
        _BreedOption('hedgehog', l10n.breedHedgehog),
        _BreedOption('chinchilla', l10n.breedChinchilla),
        _BreedOption('guineaPig', l10n.breedGuineaPig),
        _BreedOption('otherPet', l10n.breedOtherPet),
      ],
      _ => [
        _BreedOption('britishShorthair', l10n.breedBritishShorthair),
        _BreedOption('americanShorthair', l10n.breedAmericanShorthair),
        _BreedOption('ragdoll', l10n.breedRagdoll),
        _BreedOption('orangeCat', l10n.breedOrangeCat),
        _BreedOption('siamese', l10n.breedSiamese),
        _BreedOption('maineCoon', l10n.breedMaineCoon),
        _BreedOption('persian', l10n.breedPersian),
        _BreedOption('sphynx', l10n.breedSphynx),
        _BreedOption('devonRex', l10n.breedDevonRex),
        _BreedOption('norwegianForest', l10n.breedNorwegianForest),
        _BreedOption('mixedCat', l10n.breedMixedCat),
        _BreedOption('otherCat', l10n.breedOtherCat),
      ],
    };
  }
}

class _AgeStep extends StatelessWidget {
  const _AgeStep({
    required this.title,
    required this.subtitle,
    required this.selectedYears,
    required this.selectedMonths,
    required this.onYearsChanged,
    required this.onMonthsChanged,
  });

  final String title;
  final String subtitle;
  final int selectedYears;
  final int selectedMonths;
  final ValueChanged<int> onYearsChanged;
  final ValueChanged<int> onMonthsChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Text(title, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: AppSpacing.sm),
        Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: AppSpacing.xl),
        Row(
          children: [
            Expanded(
              child: _AgeWheel(
                selectedValue: selectedYears,
                maxValue: 30,
                unitLabel: l10n.ageYearsUnit,
                onSelectedItemChanged: onYearsChanged,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: _AgeWheel(
                selectedValue: selectedMonths,
                maxValue: 11,
                unitLabel: l10n.ageMonthsUnit,
                onSelectedItemChanged: onMonthsChanged,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AgeWheel extends StatelessWidget {
  const _AgeWheel({
    required this.selectedValue,
    required this.maxValue,
    required this.unitLabel,
    required this.onSelectedItemChanged,
  });

  final int selectedValue;
  final int maxValue;
  final String unitLabel;
  final ValueChanged<int> onSelectedItemChanged;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      height: 184,
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            height: 48,
            margin: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
          ),
          ListWheelScrollView.useDelegate(
            controller: FixedExtentScrollController(initialItem: selectedValue),
            itemExtent: 48,
            physics: const FixedExtentScrollPhysics(),
            perspective: 0.004,
            overAndUnderCenterOpacity: 0.45,
            onSelectedItemChanged: onSelectedItemChanged,
            childDelegate: ListWheelChildBuilderDelegate(
              childCount: maxValue + 1,
              builder: (context, index) {
                final selected = index == selectedValue;

                return Center(
                  child: Text(
                    '$index $unitLabel',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: selected
                          ? colorScheme.onPrimaryContainer
                          : colorScheme.onSurfaceVariant,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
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
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.sm,
          ),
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
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AnimatedScale(
                duration: AppDuration.normal,
                scale: selected ? 1.12 : 1,
                child: FaIcon(
                  option.icon,
                  size: 30,
                  color: selected
                      ? colorScheme.onPrimaryContainer
                      : colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                option.label,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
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
  final FaIconData icon;
  final String label;
}

class _BreedOption {
  const _BreedOption(this.key, this.label);

  final String key;
  final String label;
}
