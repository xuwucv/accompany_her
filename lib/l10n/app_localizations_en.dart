// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => '陪它呀';

  @override
  String get addPetTooltip => 'Add pet';

  @override
  String get todayCareTitle => 'Today\'s care';

  @override
  String get todayCareDescription =>
      'Track feeding, deworming, baths, vaccines, and weight changes.';

  @override
  String get emptyPetsTitle => 'No pets yet';

  @override
  String get emptyPetsDescription =>
      'Add your first pet to start tracking care here.';

  @override
  String loadFailed(Object error) {
    return 'Failed to load: $error';
  }

  @override
  String get quickRecord => 'Log care';

  @override
  String get addReminder => 'Add reminder';

  @override
  String get careReminderTitle => 'Add reminder';

  @override
  String get editCareReminderTitle => 'Edit reminder';

  @override
  String get careReminderPetLabel => 'Choose pet';

  @override
  String get careReminderTypeTitle => 'Reminder type';

  @override
  String get careReminderContentLabel => 'Reminder content';

  @override
  String get careReminderContentHint => 'Example: Give 1 tablet';

  @override
  String get careReminderNoteLabel => 'Note (optional)';

  @override
  String get careReminderNoteHint => 'Example: 30 minutes after food';

  @override
  String get careReminderDateLabel => 'Reminder date';

  @override
  String get careReminderTimeLabel => 'Reminder time';

  @override
  String get careReminderStrengthTitle => 'Reminder strength';

  @override
  String get careReminderStrengthHelpTooltip => 'Reminder strength help';

  @override
  String get careReminderStrengthHelp =>
      'Weak: sends a notification at the scheduled time.\nStrong: rings like an alarm and can be stopped or snoozed from the notification or popup.';

  @override
  String get careReminderStrengthWeak => 'Weak';

  @override
  String get careReminderStrengthStrong => 'Strong';

  @override
  String get careReminderRepeatTitle => 'Repeat';

  @override
  String get careReminderRepeatOnce => 'Once';

  @override
  String get careReminderRepeatDaily => 'Daily';

  @override
  String get careReminderRepeatWeekly => 'Weekly';

  @override
  String get careReminderRepeatMonthly => 'Monthly';

  @override
  String get careReminderRepeatYearly => 'Yearly';

  @override
  String get weekdayMonday => 'Mon';

  @override
  String get weekdayTuesday => 'Tue';

  @override
  String get weekdayWednesday => 'Wed';

  @override
  String get weekdayThursday => 'Thu';

  @override
  String get weekdayFriday => 'Fri';

  @override
  String get weekdaySaturday => 'Sat';

  @override
  String get weekdaySunday => 'Sun';

  @override
  String get monthJanuary => 'Jan';

  @override
  String get monthFebruary => 'Feb';

  @override
  String get monthMarch => 'Mar';

  @override
  String get monthApril => 'Apr';

  @override
  String get monthMay => 'May';

  @override
  String get monthJune => 'Jun';

  @override
  String get monthJuly => 'Jul';

  @override
  String get monthAugust => 'Aug';

  @override
  String get monthSeptember => 'Sep';

  @override
  String get monthOctober => 'Oct';

  @override
  String get monthNovember => 'Nov';

  @override
  String get monthDecember => 'Dec';

  @override
  String get careReminderSaveSuccess => 'Reminder saved';

  @override
  String get deleteCareReminderTitle => 'Delete reminder';

  @override
  String get deleteCareReminderDescription =>
      'This reminder will no longer fire after deletion.';

  @override
  String get careReminderPermissionDeniedTitle => 'Enable reminder permissions';

  @override
  String get careReminderPermissionDeniedDescription =>
      'The following permissions are required before this reminder can work reliably.';

  @override
  String get careReminderPermissionDeniedAction => 'Got it';

  @override
  String get careReminderPermissionSettingsAction => 'Open settings';

  @override
  String get careReminderPermissionConfirmAction => 'I enabled it';

  @override
  String get careReminderPermissionNotification => 'Notifications';

  @override
  String get careReminderPermissionNotificationDescription =>
      'Allows 陪它呀 to show reminder notifications.';

  @override
  String get careReminderPermissionExactAlarm => 'Exact reminders';

  @override
  String get careReminderPermissionExactAlarmDescription =>
      'Allows reminders to fire on time after the app is closed.';

  @override
  String get careReminderPermissionFullScreen => 'Lock screen popup';

  @override
  String get careReminderPermissionFullScreenDescription =>
      'Allows strong reminders to appear as an alarm popup on the lock screen.';

  @override
  String get careReminderPermissionBattery => 'Battery unrestricted';

  @override
  String get careReminderPermissionBatteryDescription =>
      'Prevents the system from delaying reminders in the background.';

  @override
  String get careReminderPermissionAutoStart => 'Auto-start';

  @override
  String get careReminderPermissionAutoStartDescription =>
      'Open system settings and manually allow 陪它呀 to auto-start. Return here and confirm when done.';

  @override
  String get careReminderBackgroundPermissionTitle => 'Keep reminders reliable';

  @override
  String get careReminderBackgroundPermissionDescription =>
      'To receive reminders after the app is closed, allow 陪它呀 to auto-start or run without battery restrictions in system settings.';

  @override
  String get careReminderBackgroundPermissionLater => 'Later';

  @override
  String get careReminderBackgroundPermissionAction =>
      'Open background settings';

  @override
  String get careReminderPetRequired => 'Please choose a pet first';

  @override
  String get careReminderContentRequired => 'Please enter the reminder content';

  @override
  String get careReminderPendingTitle => 'Upcoming reminders';

  @override
  String get careReminderRemindedTitle => 'Reminded';

  @override
  String get emptyRemindedCareRemindersDescription =>
      'One-time reminders show here after they are due.';

  @override
  String get emptyCareRemindersTitle => 'No reminders yet';

  @override
  String get emptyCareRemindersDescription =>
      'Add medicine, feeding, vaccine, or other future care reminders. The home page will show what is due next.';

  @override
  String get careReminderNoPetsTitle => 'Add a pet first';

  @override
  String get careReminderNoPetsDescription =>
      'Add a pet before setting medicine, feeding, vaccine, or other reminders.';

  @override
  String get careReminderAddPetAction => 'Add pet';

  @override
  String careReminderDueToday(Object time) {
    return 'Today $time';
  }

  @override
  String careReminderDueTomorrow(Object time) {
    return 'Tomorrow $time';
  }

  @override
  String careReminderDueDate(Object date, Object time) {
    return '$date $time';
  }

  @override
  String get careTypeMedicine => 'Medicine';

  @override
  String get careRecordTitle => 'Log care';

  @override
  String get careRecordPetLabel => 'Choose pet';

  @override
  String get careRecordTypeTitle => 'Care type';

  @override
  String get careRecordDetailLabel => 'Record detail';

  @override
  String get careRecordDetailHint => 'Example: 60g chicken breast';

  @override
  String get careRecordNoteLabel => 'Note (optional)';

  @override
  String get careRecordNoteHint => 'Example: Appetite normal, good energy';

  @override
  String get careRecordSaveSuccess => 'Care record saved';

  @override
  String get careRecordPetRequired => 'Please choose a pet first';

  @override
  String get careRecordDetailRequired => 'Please enter the record detail';

  @override
  String get careRecordNoPetsTitle => 'Add a pet first';

  @override
  String get careRecordNoPetsDescription =>
      'Add a pet before tracking feeding, deworming, baths, vaccines, and weight changes.';

  @override
  String get careRecordAddPetAction => 'Add pet';

  @override
  String get careTypeFeeding => 'Feeding';

  @override
  String get careTypeDeworming => 'Deworming';

  @override
  String get careTypeBath => 'Bath';

  @override
  String get careTypeVaccine => 'Vaccine';

  @override
  String get careTypeWeight => 'Weight';

  @override
  String get careRecordHistoryTitle => 'Recent records';

  @override
  String get emptyCareRecordsTitle => 'No care records yet';

  @override
  String get emptyCareRecordsDescription =>
      'Log care is for completed care. Use Add reminder for future tasks.';

  @override
  String careRecordTimeToday(Object time) {
    return 'Today $time';
  }

  @override
  String careRecordTimeDate(Object date, Object time) {
    return '$date $time';
  }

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
  String get reminderStepLabel => 'Note';

  @override
  String get back => 'Back';

  @override
  String get cancel => 'Cancel';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get clear => 'Clear';

  @override
  String get stopAlarm => 'Stop alarm';

  @override
  String get snoozeReminder => 'Snooze';

  @override
  String get loadMore => 'Load more';

  @override
  String get toTop => 'Back to top';

  @override
  String get clearRemindedCareReminders => 'Clear reminded';

  @override
  String get clearRemindedCareRemindersTitle => 'Clear reminded items?';

  @override
  String get clearRemindedCareRemindersDescription =>
      'This deletes all reminded items and cannot be undone.';

  @override
  String get noMoreRemindedCareReminders => 'No more reminded items';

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
  String get rabbitSpecies => 'Rabbit';

  @override
  String get hamsterSpecies => 'Hamster';

  @override
  String get birdSpecies => 'Bird';

  @override
  String get reptileSpecies => 'Reptile';

  @override
  String get aquaticSpecies => 'Aquatic';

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
  String get breedMaineCoon => 'Maine Coon';

  @override
  String get breedPersian => 'Persian';

  @override
  String get breedSphynx => 'Sphynx';

  @override
  String get breedDevonRex => 'Devon Rex';

  @override
  String get breedNorwegianForest => 'Norwegian Forest';

  @override
  String get breedMixedCat => 'Mixed Breed Cat';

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
  String get breedLabrador => 'Labrador';

  @override
  String get breedHusky => 'Husky';

  @override
  String get breedSamoyed => 'Samoyed';

  @override
  String get breedPomeranian => 'Pomeranian';

  @override
  String get breedFrenchBulldog => 'French Bulldog';

  @override
  String get breedGermanShepherd => 'German Shepherd';

  @override
  String get breedMixedDog => 'Mixed Breed';

  @override
  String get breedOtherDog => 'Other Dog';

  @override
  String get breedDwarfRabbit => 'Dwarf Rabbit';

  @override
  String get breedLopRabbit => 'Lop Rabbit';

  @override
  String get breedAngoraRabbit => 'Angora Rabbit';

  @override
  String get breedLionheadRabbit => 'Lionhead Rabbit';

  @override
  String get breedDutchRabbit => 'Dutch Rabbit';

  @override
  String get breedOtherRabbit => 'Other Rabbit';

  @override
  String get breedSyrianHamster => 'Syrian Hamster';

  @override
  String get breedDwarfHamster => 'Dwarf Hamster';

  @override
  String get breedRoborovskiHamster => 'Roborovski Hamster';

  @override
  String get breedChineseHamster => 'Chinese Hamster';

  @override
  String get breedOtherHamster => 'Other Hamster';

  @override
  String get breedBudgie => 'Budgie';

  @override
  String get breedCockatiel => 'Cockatiel';

  @override
  String get breedLovebird => 'Lovebird';

  @override
  String get breedParrot => 'Parrot';

  @override
  String get breedCanary => 'Canary';

  @override
  String get breedFinch => 'Finch';

  @override
  String get breedOtherBird => 'Other Bird';

  @override
  String get breedTurtle => 'Turtle';

  @override
  String get breedLizard => 'Lizard';

  @override
  String get breedGecko => 'Gecko';

  @override
  String get breedSnake => 'Snake';

  @override
  String get breedBeardedDragon => 'Bearded Dragon';

  @override
  String get breedOtherReptile => 'Other Reptile';

  @override
  String get breedGoldfish => 'Goldfish';

  @override
  String get breedBetta => 'Betta';

  @override
  String get breedGuppy => 'Guppy';

  @override
  String get breedKoi => 'Koi';

  @override
  String get breedShrimp => 'Ornamental Shrimp';

  @override
  String get breedOtherAquatic => 'Other Aquatic';

  @override
  String get breedFerret => 'Ferret';

  @override
  String get breedHedgehog => 'Hedgehog';

  @override
  String get breedChinchilla => 'Chinchilla';

  @override
  String get breedGuineaPig => 'Guinea Pig';

  @override
  String get breedOtherPet => 'Other Pet';

  @override
  String get petAgeStepTitle => 'How old are they?';

  @override
  String get petAgeStepSubtitle => 'Scroll to choose the age.';

  @override
  String get petAgeLabel => 'Age';

  @override
  String get petAgeHint => 'Example: 2 years 4 months';

  @override
  String get nextCareStepTitle => 'Anything to note?';

  @override
  String get nextCareStepSubtitle =>
      'Add habits, personality, or care notes, or skip this step.';

  @override
  String get nextCareLabel => 'Note (optional)';

  @override
  String get nextCareHint => 'Example: Afraid of baths, loves chicken treats';

  @override
  String get petNameRequired => 'Please enter the pet name';

  @override
  String get petKindRequired => 'Please enter the pet type';

  @override
  String get petAgeRequired => 'Please enter the pet age';

  @override
  String get ageYearsUnit => 'yr';

  @override
  String get ageMonthsUnit => 'mo';

  @override
  String get ageLessThanOneMonth => 'Less than 1 month';

  @override
  String ageMonthsOnly(int months) {
    return '$months mo';
  }

  @override
  String ageYearsOnly(int years) {
    return '$years yr';
  }

  @override
  String ageYearsMonths(int years, int months) {
    return '$years yr $months mo';
  }

  @override
  String get nextCareRequired => 'Please enter a note';

  @override
  String get noPetNote => 'No notes yet';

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
  String get uploadPhoto => 'Upload photo';

  @override
  String get useDefaultAvatar => 'Use default';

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
  String get cropAvatarTitle => 'Crop avatar';

  @override
  String get cropDone => 'Done';

  @override
  String get cropCancel => 'Cancel';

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
