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
  /// **'陪它呀'**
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

  /// No description provided for @emptyPetsTitle.
  ///
  /// In zh, this message translates to:
  /// **'还没有宠物'**
  String get emptyPetsTitle;

  /// No description provided for @emptyPetsDescription.
  ///
  /// In zh, this message translates to:
  /// **'先添加一只宠物，之后就能在这里查看照护信息。'**
  String get emptyPetsDescription;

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

  /// No description provided for @addReminder.
  ///
  /// In zh, this message translates to:
  /// **'加提醒'**
  String get addReminder;

  /// No description provided for @careReminderTitle.
  ///
  /// In zh, this message translates to:
  /// **'添加提醒'**
  String get careReminderTitle;

  /// No description provided for @editCareReminderTitle.
  ///
  /// In zh, this message translates to:
  /// **'编辑提醒'**
  String get editCareReminderTitle;

  /// No description provided for @careReminderPetLabel.
  ///
  /// In zh, this message translates to:
  /// **'选择宠物'**
  String get careReminderPetLabel;

  /// No description provided for @careReminderTypeTitle.
  ///
  /// In zh, this message translates to:
  /// **'提醒类型'**
  String get careReminderTypeTitle;

  /// No description provided for @careReminderContentLabel.
  ///
  /// In zh, this message translates to:
  /// **'提醒内容'**
  String get careReminderContentLabel;

  /// No description provided for @careReminderContentHint.
  ///
  /// In zh, this message translates to:
  /// **'例如：喂药 1 片'**
  String get careReminderContentHint;

  /// No description provided for @careReminderNoteLabel.
  ///
  /// In zh, this message translates to:
  /// **'备注（选填）'**
  String get careReminderNoteLabel;

  /// No description provided for @careReminderNoteHint.
  ///
  /// In zh, this message translates to:
  /// **'例如：饭后 30 分钟'**
  String get careReminderNoteHint;

  /// No description provided for @careReminderDateLabel.
  ///
  /// In zh, this message translates to:
  /// **'提醒日期'**
  String get careReminderDateLabel;

  /// No description provided for @careReminderTimeLabel.
  ///
  /// In zh, this message translates to:
  /// **'提醒时间'**
  String get careReminderTimeLabel;

  /// No description provided for @careReminderStrengthTitle.
  ///
  /// In zh, this message translates to:
  /// **'提醒方式'**
  String get careReminderStrengthTitle;

  /// No description provided for @careReminderStrengthHelpTooltip.
  ///
  /// In zh, this message translates to:
  /// **'提醒方式说明'**
  String get careReminderStrengthHelpTooltip;

  /// No description provided for @careReminderStrengthHelp.
  ///
  /// In zh, this message translates to:
  /// **'弱提醒：到点发送通知，适合普通照护事项。\n强提醒：到点以闹钟方式响铃，可在通知栏或弹窗中停止或稍后提醒。'**
  String get careReminderStrengthHelp;

  /// No description provided for @careReminderStrengthWeak.
  ///
  /// In zh, this message translates to:
  /// **'弱提醒'**
  String get careReminderStrengthWeak;

  /// No description provided for @careReminderStrengthStrong.
  ///
  /// In zh, this message translates to:
  /// **'强提醒'**
  String get careReminderStrengthStrong;

  /// No description provided for @careReminderRepeatTitle.
  ///
  /// In zh, this message translates to:
  /// **'重复'**
  String get careReminderRepeatTitle;

  /// No description provided for @careReminderRepeatOnce.
  ///
  /// In zh, this message translates to:
  /// **'一次'**
  String get careReminderRepeatOnce;

  /// No description provided for @careReminderRepeatDaily.
  ///
  /// In zh, this message translates to:
  /// **'每天'**
  String get careReminderRepeatDaily;

  /// No description provided for @careReminderRepeatWeekly.
  ///
  /// In zh, this message translates to:
  /// **'每周'**
  String get careReminderRepeatWeekly;

  /// No description provided for @careReminderRepeatMonthly.
  ///
  /// In zh, this message translates to:
  /// **'每月'**
  String get careReminderRepeatMonthly;

  /// No description provided for @careReminderRepeatYearly.
  ///
  /// In zh, this message translates to:
  /// **'每年'**
  String get careReminderRepeatYearly;

  /// No description provided for @weekdayMonday.
  ///
  /// In zh, this message translates to:
  /// **'周一'**
  String get weekdayMonday;

  /// No description provided for @weekdayTuesday.
  ///
  /// In zh, this message translates to:
  /// **'周二'**
  String get weekdayTuesday;

  /// No description provided for @weekdayWednesday.
  ///
  /// In zh, this message translates to:
  /// **'周三'**
  String get weekdayWednesday;

  /// No description provided for @weekdayThursday.
  ///
  /// In zh, this message translates to:
  /// **'周四'**
  String get weekdayThursday;

  /// No description provided for @weekdayFriday.
  ///
  /// In zh, this message translates to:
  /// **'周五'**
  String get weekdayFriday;

  /// No description provided for @weekdaySaturday.
  ///
  /// In zh, this message translates to:
  /// **'周六'**
  String get weekdaySaturday;

  /// No description provided for @weekdaySunday.
  ///
  /// In zh, this message translates to:
  /// **'周日'**
  String get weekdaySunday;

  /// No description provided for @monthJanuary.
  ///
  /// In zh, this message translates to:
  /// **'1月'**
  String get monthJanuary;

  /// No description provided for @monthFebruary.
  ///
  /// In zh, this message translates to:
  /// **'2月'**
  String get monthFebruary;

  /// No description provided for @monthMarch.
  ///
  /// In zh, this message translates to:
  /// **'3月'**
  String get monthMarch;

  /// No description provided for @monthApril.
  ///
  /// In zh, this message translates to:
  /// **'4月'**
  String get monthApril;

  /// No description provided for @monthMay.
  ///
  /// In zh, this message translates to:
  /// **'5月'**
  String get monthMay;

  /// No description provided for @monthJune.
  ///
  /// In zh, this message translates to:
  /// **'6月'**
  String get monthJune;

  /// No description provided for @monthJuly.
  ///
  /// In zh, this message translates to:
  /// **'7月'**
  String get monthJuly;

  /// No description provided for @monthAugust.
  ///
  /// In zh, this message translates to:
  /// **'8月'**
  String get monthAugust;

  /// No description provided for @monthSeptember.
  ///
  /// In zh, this message translates to:
  /// **'9月'**
  String get monthSeptember;

  /// No description provided for @monthOctober.
  ///
  /// In zh, this message translates to:
  /// **'10月'**
  String get monthOctober;

  /// No description provided for @monthNovember.
  ///
  /// In zh, this message translates to:
  /// **'11月'**
  String get monthNovember;

  /// No description provided for @monthDecember.
  ///
  /// In zh, this message translates to:
  /// **'12月'**
  String get monthDecember;

  /// No description provided for @careReminderSaveSuccess.
  ///
  /// In zh, this message translates to:
  /// **'提醒已保存'**
  String get careReminderSaveSuccess;

  /// No description provided for @deleteCareReminderTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除提醒'**
  String get deleteCareReminderTitle;

  /// No description provided for @deleteCareReminderDescription.
  ///
  /// In zh, this message translates to:
  /// **'删除后不会再触发这个提醒。'**
  String get deleteCareReminderDescription;

  /// No description provided for @careReminderPermissionDeniedTitle.
  ///
  /// In zh, this message translates to:
  /// **'开启提醒权限'**
  String get careReminderPermissionDeniedTitle;

  /// No description provided for @careReminderPermissionDeniedDescription.
  ///
  /// In zh, this message translates to:
  /// **'需要先开启以下权限，提醒才能稳定生效。'**
  String get careReminderPermissionDeniedDescription;

  /// No description provided for @careReminderPermissionDeniedAction.
  ///
  /// In zh, this message translates to:
  /// **'知道了'**
  String get careReminderPermissionDeniedAction;

  /// No description provided for @careReminderPermissionSettingsAction.
  ///
  /// In zh, this message translates to:
  /// **'去开启'**
  String get careReminderPermissionSettingsAction;

  /// No description provided for @careReminderPermissionConfirmAction.
  ///
  /// In zh, this message translates to:
  /// **'我已开启'**
  String get careReminderPermissionConfirmAction;

  /// No description provided for @careReminderPermissionNotification.
  ///
  /// In zh, this message translates to:
  /// **'通知权限'**
  String get careReminderPermissionNotification;

  /// No description provided for @careReminderPermissionNotificationDescription.
  ///
  /// In zh, this message translates to:
  /// **'允许陪它呀在到点时显示提醒通知。'**
  String get careReminderPermissionNotificationDescription;

  /// No description provided for @careReminderPermissionExactAlarm.
  ///
  /// In zh, this message translates to:
  /// **'准时提醒权限'**
  String get careReminderPermissionExactAlarm;

  /// No description provided for @careReminderPermissionExactAlarmDescription.
  ///
  /// In zh, this message translates to:
  /// **'允许应用关闭后仍按设定时间触发提醒。'**
  String get careReminderPermissionExactAlarmDescription;

  /// No description provided for @careReminderPermissionFullScreen.
  ///
  /// In zh, this message translates to:
  /// **'锁屏弹窗权限'**
  String get careReminderPermissionFullScreen;

  /// No description provided for @careReminderPermissionFullScreenDescription.
  ///
  /// In zh, this message translates to:
  /// **'允许强提醒在锁屏时以闹钟弹窗方式显示。'**
  String get careReminderPermissionFullScreenDescription;

  /// No description provided for @careReminderPermissionBattery.
  ///
  /// In zh, this message translates to:
  /// **'电池无限制'**
  String get careReminderPermissionBattery;

  /// No description provided for @careReminderPermissionBatteryDescription.
  ///
  /// In zh, this message translates to:
  /// **'避免系统在后台延迟或拦截提醒。'**
  String get careReminderPermissionBatteryDescription;

  /// No description provided for @careReminderPermissionAutoStart.
  ///
  /// In zh, this message translates to:
  /// **'自启动权限'**
  String get careReminderPermissionAutoStart;

  /// No description provided for @careReminderPermissionAutoStartDescription.
  ///
  /// In zh, this message translates to:
  /// **'打开系统设置后，需要你手动允许陪它呀自启动；完成后回到这里确认。'**
  String get careReminderPermissionAutoStartDescription;

  /// No description provided for @careReminderBackgroundPermissionTitle.
  ///
  /// In zh, this message translates to:
  /// **'保持提醒可靠'**
  String get careReminderBackgroundPermissionTitle;

  /// No description provided for @careReminderBackgroundPermissionDescription.
  ///
  /// In zh, this message translates to:
  /// **'如果希望应用关闭后仍能收到提醒，请在系统设置里允许陪它呀自启动，或关闭电池优化限制。'**
  String get careReminderBackgroundPermissionDescription;

  /// No description provided for @careReminderBackgroundPermissionLater.
  ///
  /// In zh, this message translates to:
  /// **'稍后'**
  String get careReminderBackgroundPermissionLater;

  /// No description provided for @careReminderBackgroundPermissionAction.
  ///
  /// In zh, this message translates to:
  /// **'开启自启动'**
  String get careReminderBackgroundPermissionAction;

  /// No description provided for @careReminderPetRequired.
  ///
  /// In zh, this message translates to:
  /// **'请先选择宠物'**
  String get careReminderPetRequired;

  /// No description provided for @careReminderContentRequired.
  ///
  /// In zh, this message translates to:
  /// **'请填写提醒内容'**
  String get careReminderContentRequired;

  /// No description provided for @careReminderPendingTitle.
  ///
  /// In zh, this message translates to:
  /// **'待提醒'**
  String get careReminderPendingTitle;

  /// No description provided for @careReminderRemindedTitle.
  ///
  /// In zh, this message translates to:
  /// **'已提醒'**
  String get careReminderRemindedTitle;

  /// No description provided for @emptyRemindedCareRemindersDescription.
  ///
  /// In zh, this message translates to:
  /// **'到点后的一次性提醒会显示在这里。'**
  String get emptyRemindedCareRemindersDescription;

  /// No description provided for @emptyCareRemindersTitle.
  ///
  /// In zh, this message translates to:
  /// **'还没有提醒'**
  String get emptyCareRemindersTitle;

  /// No description provided for @emptyCareRemindersDescription.
  ///
  /// In zh, this message translates to:
  /// **'添加喂药、喂食、疫苗等未来提醒，首页会展示最近要做的照护。'**
  String get emptyCareRemindersDescription;

  /// No description provided for @careReminderNoPetsTitle.
  ///
  /// In zh, this message translates to:
  /// **'先添加宠物'**
  String get careReminderNoPetsTitle;

  /// No description provided for @careReminderNoPetsDescription.
  ///
  /// In zh, this message translates to:
  /// **'添加宠物后才能设置喂药、喂食、疫苗等提醒。'**
  String get careReminderNoPetsDescription;

  /// No description provided for @careReminderAddPetAction.
  ///
  /// In zh, this message translates to:
  /// **'去添加'**
  String get careReminderAddPetAction;

  /// No description provided for @careReminderDueToday.
  ///
  /// In zh, this message translates to:
  /// **'今天 {time}'**
  String careReminderDueToday(Object time);

  /// No description provided for @careReminderDueTomorrow.
  ///
  /// In zh, this message translates to:
  /// **'明天 {time}'**
  String careReminderDueTomorrow(Object time);

  /// No description provided for @careReminderDueDate.
  ///
  /// In zh, this message translates to:
  /// **'{date} {time}'**
  String careReminderDueDate(Object date, Object time);

  /// No description provided for @careTypeMedicine.
  ///
  /// In zh, this message translates to:
  /// **'喂药'**
  String get careTypeMedicine;

  /// No description provided for @careRecordTitle.
  ///
  /// In zh, this message translates to:
  /// **'记一笔照护'**
  String get careRecordTitle;

  /// No description provided for @careRecordPetLabel.
  ///
  /// In zh, this message translates to:
  /// **'选择宠物'**
  String get careRecordPetLabel;

  /// No description provided for @careRecordTypeTitle.
  ///
  /// In zh, this message translates to:
  /// **'照护类型'**
  String get careRecordTypeTitle;

  /// No description provided for @careRecordDetailLabel.
  ///
  /// In zh, this message translates to:
  /// **'记录内容'**
  String get careRecordDetailLabel;

  /// No description provided for @careRecordDetailHint.
  ///
  /// In zh, this message translates to:
  /// **'例如：鸡胸肉 60g'**
  String get careRecordDetailHint;

  /// No description provided for @careRecordNoteLabel.
  ///
  /// In zh, this message translates to:
  /// **'备注（选填）'**
  String get careRecordNoteLabel;

  /// No description provided for @careRecordNoteHint.
  ///
  /// In zh, this message translates to:
  /// **'例如：食欲正常，精神很好'**
  String get careRecordNoteHint;

  /// No description provided for @careRecordSaveSuccess.
  ///
  /// In zh, this message translates to:
  /// **'照护记录已保存'**
  String get careRecordSaveSuccess;

  /// No description provided for @careRecordPetRequired.
  ///
  /// In zh, this message translates to:
  /// **'请先选择宠物'**
  String get careRecordPetRequired;

  /// No description provided for @careRecordDetailRequired.
  ///
  /// In zh, this message translates to:
  /// **'请填写记录内容'**
  String get careRecordDetailRequired;

  /// No description provided for @careRecordNoPetsTitle.
  ///
  /// In zh, this message translates to:
  /// **'先添加宠物'**
  String get careRecordNoPetsTitle;

  /// No description provided for @careRecordNoPetsDescription.
  ///
  /// In zh, this message translates to:
  /// **'添加宠物后才能记录喂食、驱虫、洗澡、疫苗和体重变化。'**
  String get careRecordNoPetsDescription;

  /// No description provided for @careRecordAddPetAction.
  ///
  /// In zh, this message translates to:
  /// **'去添加'**
  String get careRecordAddPetAction;

  /// No description provided for @careTypeFeeding.
  ///
  /// In zh, this message translates to:
  /// **'喂食'**
  String get careTypeFeeding;

  /// No description provided for @careTypeDeworming.
  ///
  /// In zh, this message translates to:
  /// **'驱虫'**
  String get careTypeDeworming;

  /// No description provided for @careTypeBath.
  ///
  /// In zh, this message translates to:
  /// **'洗澡'**
  String get careTypeBath;

  /// No description provided for @careTypeVaccine.
  ///
  /// In zh, this message translates to:
  /// **'疫苗'**
  String get careTypeVaccine;

  /// No description provided for @careTypeWeight.
  ///
  /// In zh, this message translates to:
  /// **'体重'**
  String get careTypeWeight;

  /// No description provided for @careRecordHistoryTitle.
  ///
  /// In zh, this message translates to:
  /// **'最近记录'**
  String get careRecordHistoryTitle;

  /// No description provided for @emptyCareRecordsTitle.
  ///
  /// In zh, this message translates to:
  /// **'还没有照护记录'**
  String get emptyCareRecordsTitle;

  /// No description provided for @emptyCareRecordsDescription.
  ///
  /// In zh, this message translates to:
  /// **'记一笔用于记录已经完成的照护；要安排未来事项，请使用加提醒。'**
  String get emptyCareRecordsDescription;

  /// No description provided for @careRecordTimeToday.
  ///
  /// In zh, this message translates to:
  /// **'今天 {time}'**
  String careRecordTimeToday(Object time);

  /// No description provided for @careRecordTimeDate.
  ///
  /// In zh, this message translates to:
  /// **'{date} {time}'**
  String careRecordTimeDate(Object date, Object time);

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
  /// **'备注'**
  String get reminderStepLabel;

  /// No description provided for @back.
  ///
  /// In zh, this message translates to:
  /// **'上一步'**
  String get back;

  /// No description provided for @cancel.
  ///
  /// In zh, this message translates to:
  /// **'取消'**
  String get cancel;

  /// No description provided for @edit.
  ///
  /// In zh, this message translates to:
  /// **'编辑'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In zh, this message translates to:
  /// **'删除'**
  String get delete;

  /// No description provided for @clear.
  ///
  /// In zh, this message translates to:
  /// **'清除'**
  String get clear;

  /// No description provided for @stopAlarm.
  ///
  /// In zh, this message translates to:
  /// **'停止闹钟'**
  String get stopAlarm;

  /// No description provided for @snoozeReminder.
  ///
  /// In zh, this message translates to:
  /// **'稍后提醒'**
  String get snoozeReminder;

  /// No description provided for @loadMore.
  ///
  /// In zh, this message translates to:
  /// **'加载更多'**
  String get loadMore;

  /// No description provided for @toTop.
  ///
  /// In zh, this message translates to:
  /// **'到顶'**
  String get toTop;

  /// No description provided for @clearRemindedCareReminders.
  ///
  /// In zh, this message translates to:
  /// **'清除已提醒'**
  String get clearRemindedCareReminders;

  /// No description provided for @clearRemindedCareRemindersTitle.
  ///
  /// In zh, this message translates to:
  /// **'清除已提醒？'**
  String get clearRemindedCareRemindersTitle;

  /// No description provided for @clearRemindedCareRemindersDescription.
  ///
  /// In zh, this message translates to:
  /// **'会删除所有已提醒记录，此操作无法撤销。'**
  String get clearRemindedCareRemindersDescription;

  /// No description provided for @noMoreRemindedCareReminders.
  ///
  /// In zh, this message translates to:
  /// **'没有更多已提醒'**
  String get noMoreRemindedCareReminders;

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

  /// No description provided for @rabbitSpecies.
  ///
  /// In zh, this message translates to:
  /// **'兔'**
  String get rabbitSpecies;

  /// No description provided for @hamsterSpecies.
  ///
  /// In zh, this message translates to:
  /// **'仓鼠'**
  String get hamsterSpecies;

  /// No description provided for @birdSpecies.
  ///
  /// In zh, this message translates to:
  /// **'鸟'**
  String get birdSpecies;

  /// No description provided for @reptileSpecies.
  ///
  /// In zh, this message translates to:
  /// **'爬宠'**
  String get reptileSpecies;

  /// No description provided for @aquaticSpecies.
  ///
  /// In zh, this message translates to:
  /// **'水族'**
  String get aquaticSpecies;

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

  /// No description provided for @breedMaineCoon.
  ///
  /// In zh, this message translates to:
  /// **'缅因'**
  String get breedMaineCoon;

  /// No description provided for @breedPersian.
  ///
  /// In zh, this message translates to:
  /// **'波斯'**
  String get breedPersian;

  /// No description provided for @breedSphynx.
  ///
  /// In zh, this message translates to:
  /// **'无毛猫'**
  String get breedSphynx;

  /// No description provided for @breedDevonRex.
  ///
  /// In zh, this message translates to:
  /// **'德文卷毛'**
  String get breedDevonRex;

  /// No description provided for @breedNorwegianForest.
  ///
  /// In zh, this message translates to:
  /// **'挪威森林'**
  String get breedNorwegianForest;

  /// No description provided for @breedMixedCat.
  ///
  /// In zh, this message translates to:
  /// **'串串猫'**
  String get breedMixedCat;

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

  /// No description provided for @breedLabrador.
  ///
  /// In zh, this message translates to:
  /// **'拉布拉多'**
  String get breedLabrador;

  /// No description provided for @breedHusky.
  ///
  /// In zh, this message translates to:
  /// **'哈士奇'**
  String get breedHusky;

  /// No description provided for @breedSamoyed.
  ///
  /// In zh, this message translates to:
  /// **'萨摩耶'**
  String get breedSamoyed;

  /// No description provided for @breedPomeranian.
  ///
  /// In zh, this message translates to:
  /// **'博美'**
  String get breedPomeranian;

  /// No description provided for @breedFrenchBulldog.
  ///
  /// In zh, this message translates to:
  /// **'法斗'**
  String get breedFrenchBulldog;

  /// No description provided for @breedGermanShepherd.
  ///
  /// In zh, this message translates to:
  /// **'德牧'**
  String get breedGermanShepherd;

  /// No description provided for @breedMixedDog.
  ///
  /// In zh, this message translates to:
  /// **'串串'**
  String get breedMixedDog;

  /// No description provided for @breedOtherDog.
  ///
  /// In zh, this message translates to:
  /// **'其他狗'**
  String get breedOtherDog;

  /// No description provided for @breedDwarfRabbit.
  ///
  /// In zh, this message translates to:
  /// **'侏儒兔'**
  String get breedDwarfRabbit;

  /// No description provided for @breedLopRabbit.
  ///
  /// In zh, this message translates to:
  /// **'垂耳兔'**
  String get breedLopRabbit;

  /// No description provided for @breedAngoraRabbit.
  ///
  /// In zh, this message translates to:
  /// **'安哥拉兔'**
  String get breedAngoraRabbit;

  /// No description provided for @breedLionheadRabbit.
  ///
  /// In zh, this message translates to:
  /// **'狮子兔'**
  String get breedLionheadRabbit;

  /// No description provided for @breedDutchRabbit.
  ///
  /// In zh, this message translates to:
  /// **'荷兰兔'**
  String get breedDutchRabbit;

  /// No description provided for @breedOtherRabbit.
  ///
  /// In zh, this message translates to:
  /// **'其他兔'**
  String get breedOtherRabbit;

  /// No description provided for @breedSyrianHamster.
  ///
  /// In zh, this message translates to:
  /// **'金丝熊'**
  String get breedSyrianHamster;

  /// No description provided for @breedDwarfHamster.
  ///
  /// In zh, this message translates to:
  /// **'侏儒仓鼠'**
  String get breedDwarfHamster;

  /// No description provided for @breedRoborovskiHamster.
  ///
  /// In zh, this message translates to:
  /// **'老公公'**
  String get breedRoborovskiHamster;

  /// No description provided for @breedChineseHamster.
  ///
  /// In zh, this message translates to:
  /// **'中国仓鼠'**
  String get breedChineseHamster;

  /// No description provided for @breedOtherHamster.
  ///
  /// In zh, this message translates to:
  /// **'其他仓鼠'**
  String get breedOtherHamster;

  /// No description provided for @breedBudgie.
  ///
  /// In zh, this message translates to:
  /// **'虎皮鹦鹉'**
  String get breedBudgie;

  /// No description provided for @breedCockatiel.
  ///
  /// In zh, this message translates to:
  /// **'玄凤'**
  String get breedCockatiel;

  /// No description provided for @breedLovebird.
  ///
  /// In zh, this message translates to:
  /// **'牡丹鹦鹉'**
  String get breedLovebird;

  /// No description provided for @breedParrot.
  ///
  /// In zh, this message translates to:
  /// **'鹦鹉'**
  String get breedParrot;

  /// No description provided for @breedCanary.
  ///
  /// In zh, this message translates to:
  /// **'金丝雀'**
  String get breedCanary;

  /// No description provided for @breedFinch.
  ///
  /// In zh, this message translates to:
  /// **'文鸟'**
  String get breedFinch;

  /// No description provided for @breedOtherBird.
  ///
  /// In zh, this message translates to:
  /// **'其他鸟'**
  String get breedOtherBird;

  /// No description provided for @breedTurtle.
  ///
  /// In zh, this message translates to:
  /// **'龟'**
  String get breedTurtle;

  /// No description provided for @breedLizard.
  ///
  /// In zh, this message translates to:
  /// **'蜥蜴'**
  String get breedLizard;

  /// No description provided for @breedGecko.
  ///
  /// In zh, this message translates to:
  /// **'守宫'**
  String get breedGecko;

  /// No description provided for @breedSnake.
  ///
  /// In zh, this message translates to:
  /// **'蛇'**
  String get breedSnake;

  /// No description provided for @breedBeardedDragon.
  ///
  /// In zh, this message translates to:
  /// **'鬃狮蜥'**
  String get breedBeardedDragon;

  /// No description provided for @breedOtherReptile.
  ///
  /// In zh, this message translates to:
  /// **'其他爬宠'**
  String get breedOtherReptile;

  /// No description provided for @breedGoldfish.
  ///
  /// In zh, this message translates to:
  /// **'金鱼'**
  String get breedGoldfish;

  /// No description provided for @breedBetta.
  ///
  /// In zh, this message translates to:
  /// **'斗鱼'**
  String get breedBetta;

  /// No description provided for @breedGuppy.
  ///
  /// In zh, this message translates to:
  /// **'孔雀鱼'**
  String get breedGuppy;

  /// No description provided for @breedKoi.
  ///
  /// In zh, this message translates to:
  /// **'锦鲤'**
  String get breedKoi;

  /// No description provided for @breedShrimp.
  ///
  /// In zh, this message translates to:
  /// **'观赏虾'**
  String get breedShrimp;

  /// No description provided for @breedOtherAquatic.
  ///
  /// In zh, this message translates to:
  /// **'其他水族'**
  String get breedOtherAquatic;

  /// No description provided for @breedFerret.
  ///
  /// In zh, this message translates to:
  /// **'雪貂'**
  String get breedFerret;

  /// No description provided for @breedHedgehog.
  ///
  /// In zh, this message translates to:
  /// **'刺猬'**
  String get breedHedgehog;

  /// No description provided for @breedChinchilla.
  ///
  /// In zh, this message translates to:
  /// **'龙猫'**
  String get breedChinchilla;

  /// No description provided for @breedGuineaPig.
  ///
  /// In zh, this message translates to:
  /// **'豚鼠'**
  String get breedGuineaPig;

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
  /// **'上下滑动选择年龄。'**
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
  /// **'还有什么想备注？'**
  String get nextCareStepTitle;

  /// No description provided for @nextCareStepSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'可以写习惯、性格、注意事项，也可以直接跳过。'**
  String get nextCareStepSubtitle;

  /// No description provided for @nextCareLabel.
  ///
  /// In zh, this message translates to:
  /// **'备注（选填）'**
  String get nextCareLabel;

  /// No description provided for @nextCareHint.
  ///
  /// In zh, this message translates to:
  /// **'例如：怕洗澡，喜欢鸡肉冻干'**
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

  /// No description provided for @ageYearsUnit.
  ///
  /// In zh, this message translates to:
  /// **'岁'**
  String get ageYearsUnit;

  /// No description provided for @ageMonthsUnit.
  ///
  /// In zh, this message translates to:
  /// **'个月'**
  String get ageMonthsUnit;

  /// No description provided for @ageLessThanOneMonth.
  ///
  /// In zh, this message translates to:
  /// **'未满 1 个月'**
  String get ageLessThanOneMonth;

  /// No description provided for @ageMonthsOnly.
  ///
  /// In zh, this message translates to:
  /// **'{months} 个月'**
  String ageMonthsOnly(int months);

  /// No description provided for @ageYearsOnly.
  ///
  /// In zh, this message translates to:
  /// **'{years} 岁'**
  String ageYearsOnly(int years);

  /// No description provided for @ageYearsMonths.
  ///
  /// In zh, this message translates to:
  /// **'{years} 岁 {months} 个月'**
  String ageYearsMonths(int years, int months);

  /// No description provided for @nextCareRequired.
  ///
  /// In zh, this message translates to:
  /// **'请填写备注'**
  String get nextCareRequired;

  /// No description provided for @noPetNote.
  ///
  /// In zh, this message translates to:
  /// **'暂无备注'**
  String get noPetNote;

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

  /// No description provided for @uploadPhoto.
  ///
  /// In zh, this message translates to:
  /// **'上传照片'**
  String get uploadPhoto;

  /// No description provided for @useDefaultAvatar.
  ///
  /// In zh, this message translates to:
  /// **'使用默认'**
  String get useDefaultAvatar;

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

  /// No description provided for @cropAvatarTitle.
  ///
  /// In zh, this message translates to:
  /// **'裁剪头像'**
  String get cropAvatarTitle;

  /// No description provided for @cropDone.
  ///
  /// In zh, this message translates to:
  /// **'完成'**
  String get cropDone;

  /// No description provided for @cropCancel.
  ///
  /// In zh, this message translates to:
  /// **'取消'**
  String get cropCancel;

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
