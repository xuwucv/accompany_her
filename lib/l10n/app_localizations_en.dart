// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Chongji';

  @override
  String get addPetTooltip => 'Add pet';

  @override
  String get todayCareTitle => 'Today\'s care';

  @override
  String get todayCareDescription =>
      'Track feeding, deworming, baths, vaccines, and weight changes.';

  @override
  String loadFailed(Object error) {
    return 'Failed to load: $error';
  }

  @override
  String get quickRecord => 'Log care';

  @override
  String get addPetTitle => 'Add pet';

  @override
  String stepProgress(int current, int total) {
    return 'Step $current / $total';
  }

  @override
  String get avatarStepLabel => 'Avatar';

  @override
  String get nameStepLabel => 'Name';

  @override
  String get kindStepLabel => 'Type';

  @override
  String get ageStepLabel => 'Age';

  @override
  String get reminderStepLabel => 'Reminder';

  @override
  String get back => 'Back';

  @override
  String get next => 'Next';

  @override
  String get save => 'Save';

  @override
  String get petNameStepTitle => 'What is their name?';

  @override
  String get petNameStepSubtitle =>
      'The name will appear on the home pet card.';

  @override
  String get petNameLabel => 'Pet name';

  @override
  String get petNameHint => 'Example: Nugget';

  @override
  String get petKindStepTitle => 'What type are they?';

  @override
  String get petKindStepSubtitle =>
      'Choose cat, dog, or another pet type, then select a breed or type.';

  @override
  String get petKindLabel => 'Pet type';

  @override
  String get petSpeciesTitle => 'Pet type';

  @override
  String get petBreedTitle => 'Breed or type';

  @override
  String get catSpecies => 'Cat';

  @override
  String get dogSpecies => 'Dog';

  @override
  String get otherSpecies => 'Other';

  @override
  String selectSpeciesSemantics(Object label) {
    return 'Select $label type';
  }

  @override
  String get breedBritishShorthair => 'British Shorthair';

  @override
  String get breedAmericanShorthair => 'American Shorthair';

  @override
  String get breedRagdoll => 'Ragdoll';

  @override
  String get breedOrangeCat => 'Orange Cat';

  @override
  String get breedSiamese => 'Siamese';

  @override
  String get breedOtherCat => 'Other Cat';

  @override
  String get breedCorgi => 'Corgi';

  @override
  String get breedGoldenRetriever => 'Golden Retriever';

  @override
  String get breedPoodle => 'Poodle';

  @override
  String get breedShibaInu => 'Shiba Inu';

  @override
  String get breedBorderCollie => 'Border Collie';

  @override
  String get breedOtherDog => 'Other Dog';

  @override
  String get breedHamster => 'Hamster';

  @override
  String get breedRabbit => 'Rabbit';

  @override
  String get breedBird => 'Bird';

  @override
  String get breedTurtle => 'Turtle';

  @override
  String get breedFish => 'Fish';

  @override
  String get breedOtherPet => 'Other Pet';

  @override
  String get petAgeStepTitle => 'How old are they?';

  @override
  String get petAgeStepSubtitle =>
      'Natural language is fine. You can refine it later.';

  @override
  String get petAgeLabel => 'Age';

  @override
  String get petAgeHint => 'Example: 2 years 4 months';

  @override
  String get nextCareStepTitle => 'What care is next?';

  @override
  String get nextCareStepSubtitle =>
      'Start with the nearest item. You can add more later.';

  @override
  String get nextCareLabel => 'Next care reminder';

  @override
  String get nextCareHint => 'Example: Deworming at 8:00 PM';

  @override
  String get petNameRequired => 'Please enter the pet name';

  @override
  String get petKindRequired => 'Please enter the pet type';

  @override
  String get petAgeRequired => 'Please enter the pet age';

  @override
  String get nextCareRequired => 'Please enter the next care reminder';

  @override
  String get avatarPickFailed =>
      'Avatar upload failed. Please try again later.';

  @override
  String get avatarStepTitle => 'Choose an avatar first';

  @override
  String get avatarStepSubtitle =>
      'Upload from your gallery or continue with the default avatar.';

  @override
  String get presetAvatarTitle => 'Preset avatars';

  @override
  String get uploadAvatar => 'Upload pet avatar';

  @override
  String get avatarSelected => 'Avatar selected';

  @override
  String get uploadAvatarDescription => 'Choose a photo from your gallery.';

  @override
  String get defaultAvatarDescription =>
      'If you skip upload, the default avatar will be used.';

  @override
  String get avatarSelectedDescription =>
      'It will appear on the home card after saving.';

  @override
  String get upload => 'Upload';

  @override
  String get change => 'Change';

  @override
  String get defaultAvatar => 'Default';

  @override
  String get catAvatar => 'Cat';

  @override
  String get dogAvatar => 'Dog';

  @override
  String get birdAvatar => 'Bird';

  @override
  String get otherAvatar => 'Other';

  @override
  String selectAvatarSemantics(Object label) {
    return 'Select $label avatar';
  }
}
