import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In zh, this message translates to:
  /// **'宠记'**
  String get appTitle;

  /// No description provided for @addPetTooltip.
  ///
  /// In zh, this message translates to:
  /// **'添加宠物'**
  String get addPetTooltip;

  /// No description provided for @todayCareTitle.
  ///
  /// In zh, this message translates to:
  /// **'今天的照护'**
  String get todayCareTitle;

  /// No description provided for @todayCareDescription.
  ///
  /// In zh, this message translates to:
  /// **'记录喂食、驱虫、洗澡、疫苗和体重变化。'**
  String get todayCareDescription;

  /// No description provided for @loadFailed.
  ///
  /// In zh, this message translates to:
  /// **'加载失败：{error}'**
  String loadFailed(Object error);

  /// No description provided for @quickRecord.
  ///
  /// In zh, this message translates to:
  /// **'记一笔'**
  String get quickRecord;

  /// No description provided for @addPetTitle.
  ///
  /// In zh, this message translates to:
  /// **'添加宠物'**
  String get addPetTitle;

  /// No description provided for @stepProgress.
  ///
  /// In zh, this message translates to:
  /// **'第 {current} 步 / {total}'**
  String stepProgress(int current, int total);

  /// No description provided for @avatarStepLabel.
  ///
  /// In zh, this message translates to:
  /// **'头像'**
  String get avatarStepLabel;

  /// No description provided for @nameStepLabel.
  ///
  /// In zh, this message translates to:
  /// **'名称'**
  String get nameStepLabel;

  /// No description provided for @kindStepLabel.
  ///
  /// In zh, this message translates to:
  /// **'种类'**
  String get kindStepLabel;

  /// No description provided for @ageStepLabel.
  ///
  /// In zh, this message translates to:
  /// **'年龄'**
  String get ageStepLabel;

  /// No description provided for @reminderStepLabel.
  ///
  /// In zh, this message translates to:
  /// **'提醒'**
  String get reminderStepLabel;

  /// No description provided for @back.
  ///
  /// In zh, this message translates to:
  /// **'上一步'**
  String get back;

  /// No description provided for @next.
  ///
  /// In zh, this message translates to:
  /// **'下一步'**
  String get next;

  /// No description provided for @save.
  ///
  /// In zh, this message translates to:
  /// **'保存'**
  String get save;

  /// No description provided for @petNameStepTitle.
  ///
  /// In zh, this message translates to:
  /// **'它叫什么名字？'**
  String get petNameStepTitle;

  /// No description provided for @petNameStepSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'名字会显示在首页宠物卡片上。'**
  String get petNameStepSubtitle;

  /// No description provided for @petNameLabel.
  ///
  /// In zh, this message translates to:
  /// **'宠物名称'**
  String get petNameLabel;

  /// No description provided for @petNameHint.
  ///
  /// In zh, this message translates to:
  /// **'例如：奶盖'**
  String get petNameHint;

  /// No description provided for @petKindStepTitle.
  ///
  /// In zh, this message translates to:
  /// **'它是什么类型？'**
  String get petKindStepTitle;

  /// No description provided for @petKindStepSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'先选择猫、狗或其他宠物，再选择具体品种或类型。'**
  String get petKindStepSubtitle;

  /// No description provided for @petKindLabel.
  ///
  /// In zh, this message translates to:
  /// **'宠物种类'**
  String get petKindLabel;

  /// No description provided for @petSpeciesTitle.
  ///
  /// In zh, this message translates to:
  /// **'宠物类型'**
  String get petSpeciesTitle;

  /// No description provided for @petBreedTitle.
  ///
  /// In zh, this message translates to:
  /// **'品种或类型'**
  String get petBreedTitle;

  /// No description provided for @catSpecies.
  ///
  /// In zh, this message translates to:
  /// **'猫'**
  String get catSpecies;

  /// No description provided for @dogSpecies.
  ///
  /// In zh, this message translates to:
  /// **'狗'**
  String get dogSpecies;

  /// No description provided for @otherSpecies.
  ///
  /// In zh, this message translates to:
  /// **'其他'**
  String get otherSpecies;

  /// No description provided for @selectSpeciesSemantics.
  ///
  /// In zh, this message translates to:
  /// **'选择{label}类型'**
  String selectSpeciesSemantics(Object label);

  /// No description provided for @breedBritishShorthair.
  ///
  /// In zh, this message translates to:
  /// **'英短'**
  String get breedBritishShorthair;

  /// No description provided for @breedAmericanShorthair.
  ///
  /// In zh, this message translates to:
  /// **'美短'**
  String get breedAmericanShorthair;

  /// No description provided for @breedRagdoll.
  ///
  /// In zh, this message translates to:
  /// **'布偶'**
  String get breedRagdoll;

  /// No description provided for @breedOrangeCat.
  ///
  /// In zh, this message translates to:
  /// **'橘猫'**
  String get breedOrangeCat;

  /// No description provided for @breedSiamese.
  ///
  /// In zh, this message translates to:
  /// **'暹罗'**
  String get breedSiamese;

  /// No description provided for @breedOtherCat.
  ///
  /// In zh, this message translates to:
  /// **'其他猫'**
  String get breedOtherCat;

  /// No description provided for @breedCorgi.
  ///
  /// In zh, this message translates to:
  /// **'柯基'**
  String get breedCorgi;

  /// No description provided for @breedGoldenRetriever.
  ///
  /// In zh, this message translates to:
  /// **'金毛'**
  String get breedGoldenRetriever;

  /// No description provided for @breedPoodle.
  ///
  /// In zh, this message translates to:
  /// **'泰迪'**
  String get breedPoodle;

  /// No description provided for @breedShibaInu.
  ///
  /// In zh, this message translates to:
  /// **'柴犬'**
  String get breedShibaInu;

  /// No description provided for @breedBorderCollie.
  ///
  /// In zh, this message translates to:
  /// **'边牧'**
  String get breedBorderCollie;

  /// No description provided for @breedOtherDog.
  ///
  /// In zh, this message translates to:
  /// **'其他狗'**
  String get breedOtherDog;

  /// No description provided for @breedHamster.
  ///
  /// In zh, this message translates to:
  /// **'仓鼠'**
  String get breedHamster;

  /// No description provided for @breedRabbit.
  ///
  /// In zh, this message translates to:
  /// **'兔子'**
  String get breedRabbit;

  /// No description provided for @breedBird.
  ///
  /// In zh, this message translates to:
  /// **'鸟'**
  String get breedBird;

  /// No description provided for @breedTurtle.
  ///
  /// In zh, this message translates to:
  /// **'龟'**
  String get breedTurtle;

  /// No description provided for @breedFish.
  ///
  /// In zh, this message translates to:
  /// **'鱼'**
  String get breedFish;

  /// No description provided for @breedOtherPet.
  ///
  /// In zh, this message translates to:
  /// **'其他宠物'**
  String get breedOtherPet;

  /// No description provided for @petAgeStepTitle.
  ///
  /// In zh, this message translates to:
  /// **'它多大了？'**
  String get petAgeStepTitle;

  /// No description provided for @petAgeStepSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'用自然语言记录即可，后续可以再精细化。'**
  String get petAgeStepSubtitle;

  /// No description provided for @petAgeLabel.
  ///
  /// In zh, this message translates to:
  /// **'年龄'**
  String get petAgeLabel;

  /// No description provided for @petAgeHint.
  ///
  /// In zh, this message translates to:
  /// **'例如：2 岁 4 个月'**
  String get petAgeHint;

  /// No description provided for @nextCareStepTitle.
  ///
  /// In zh, this message translates to:
  /// **'下一次要照护什么？'**
  String get nextCareStepTitle;

  /// No description provided for @nextCareStepSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'先记录最近一项，之后可以继续补充。'**
  String get nextCareStepSubtitle;

  /// No description provided for @nextCareLabel.
  ///
  /// In zh, this message translates to:
  /// **'下一项照护提醒'**
  String get nextCareLabel;

  /// No description provided for @nextCareHint.
  ///
  /// In zh, this message translates to:
  /// **'例如：今晚 20:00 驱虫提醒'**
  String get nextCareHint;

  /// No description provided for @petNameRequired.
  ///
  /// In zh, this message translates to:
  /// **'请填写宠物名称'**
  String get petNameRequired;

  /// No description provided for @petKindRequired.
  ///
  /// In zh, this message translates to:
  /// **'请填写宠物种类'**
  String get petKindRequired;

  /// No description provided for @petAgeRequired.
  ///
  /// In zh, this message translates to:
  /// **'请填写宠物年龄'**
  String get petAgeRequired;

  /// No description provided for @nextCareRequired.
  ///
  /// In zh, this message translates to:
  /// **'请填写下一项照护提醒'**
  String get nextCareRequired;

  /// No description provided for @avatarPickFailed.
  ///
  /// In zh, this message translates to:
  /// **'头像上传失败，请稍后再试'**
  String get avatarPickFailed;

  /// No description provided for @avatarStepTitle.
  ///
  /// In zh, this message translates to:
  /// **'先选一个头像'**
  String get avatarStepTitle;

  /// No description provided for @avatarStepSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'可以从相册上传，也可以先用默认头像继续。'**
  String get avatarStepSubtitle;

  /// No description provided for @presetAvatarTitle.
  ///
  /// In zh, this message translates to:
  /// **'预设头像'**
  String get presetAvatarTitle;

  /// No description provided for @uploadAvatar.
  ///
  /// In zh, this message translates to:
  /// **'上传宠物头像'**
  String get uploadAvatar;

  /// No description provided for @avatarSelected.
  ///
  /// In zh, this message translates to:
  /// **'已选择头像'**
  String get avatarSelected;

  /// No description provided for @uploadAvatarDescription.
  ///
  /// In zh, this message translates to:
  /// **'支持从相册选择照片。'**
  String get uploadAvatarDescription;

  /// No description provided for @defaultAvatarDescription.
  ///
  /// In zh, this message translates to:
  /// **'不上传时会自动使用默认头像。'**
  String get defaultAvatarDescription;

  /// No description provided for @avatarSelectedDescription.
  ///
  /// In zh, this message translates to:
  /// **'保存后会显示在首页卡片。'**
  String get avatarSelectedDescription;

  /// No description provided for @upload.
  ///
  /// In zh, this message translates to:
  /// **'上传'**
  String get upload;

  /// No description provided for @change.
  ///
  /// In zh, this message translates to:
  /// **'更换'**
  String get change;

  /// No description provided for @defaultAvatar.
  ///
  /// In zh, this message translates to:
  /// **'默认'**
  String get defaultAvatar;

  /// No description provided for @catAvatar.
  ///
  /// In zh, this message translates to:
  /// **'猫咪'**
  String get catAvatar;

  /// No description provided for @dogAvatar.
  ///
  /// In zh, this message translates to:
  /// **'狗狗'**
  String get dogAvatar;

  /// No description provided for @birdAvatar.
  ///
  /// In zh, this message translates to:
  /// **'小鸟'**
  String get birdAvatar;

  /// No description provided for @otherAvatar.
  ///
  /// In zh, this message translates to:
  /// **'其他'**
  String get otherAvatar;

  /// No description provided for @selectAvatarSemantics.
  ///
  /// In zh, this message translates to:
  /// **'选择{label}头像'**
  String selectAvatarSemantics(Object label);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
