// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => '陪它呀';

  @override
  String get addPetTooltip => '添加宠物';

  @override
  String get todayCareTitle => '今天的照护';

  @override
  String get todayCareDescription => '记录喂食、驱虫、洗澡、疫苗和体重变化。';

  @override
  String get emptyPetsTitle => '还没有宠物';

  @override
  String get emptyPetsDescription => '先添加一只宠物，之后就能在这里查看照护信息。';

  @override
  String loadFailed(Object error) {
    return '加载失败：$error';
  }

  @override
  String get quickRecord => '记一笔';

  @override
  String get addReminder => '加提醒';

  @override
  String get careReminderTitle => '添加提醒';

  @override
  String get editCareReminderTitle => '编辑提醒';

  @override
  String get careReminderPetLabel => '选择宠物';

  @override
  String get careReminderTypeTitle => '提醒类型';

  @override
  String get careReminderContentLabel => '提醒内容';

  @override
  String get careReminderContentHint => '例如：喂药 1 片';

  @override
  String get careReminderNoteLabel => '备注（选填）';

  @override
  String get careReminderNoteHint => '例如：饭后 30 分钟';

  @override
  String get careReminderDateLabel => '提醒日期';

  @override
  String get careReminderTimeLabel => '提醒时间';

  @override
  String get careReminderStrengthTitle => '提醒方式';

  @override
  String get careReminderStrengthHelpTooltip => '提醒方式说明';

  @override
  String get careReminderStrengthHelp =>
      '弱提醒：到点发送通知，适合普通照护事项。\n强提醒：到点以闹钟方式响铃，可在通知栏或弹窗中停止或稍后提醒。';

  @override
  String get careReminderStrengthWeak => '弱提醒';

  @override
  String get careReminderStrengthStrong => '强提醒';

  @override
  String get careReminderRepeatTitle => '重复';

  @override
  String get careReminderRepeatOnce => '一次';

  @override
  String get careReminderRepeatDaily => '每天';

  @override
  String get careReminderRepeatWeekly => '每周';

  @override
  String get careReminderRepeatMonthly => '每月';

  @override
  String get careReminderRepeatYearly => '每年';

  @override
  String get weekdayMonday => '周一';

  @override
  String get weekdayTuesday => '周二';

  @override
  String get weekdayWednesday => '周三';

  @override
  String get weekdayThursday => '周四';

  @override
  String get weekdayFriday => '周五';

  @override
  String get weekdaySaturday => '周六';

  @override
  String get weekdaySunday => '周日';

  @override
  String get monthJanuary => '1月';

  @override
  String get monthFebruary => '2月';

  @override
  String get monthMarch => '3月';

  @override
  String get monthApril => '4月';

  @override
  String get monthMay => '5月';

  @override
  String get monthJune => '6月';

  @override
  String get monthJuly => '7月';

  @override
  String get monthAugust => '8月';

  @override
  String get monthSeptember => '9月';

  @override
  String get monthOctober => '10月';

  @override
  String get monthNovember => '11月';

  @override
  String get monthDecember => '12月';

  @override
  String get careReminderSaveSuccess => '提醒已保存';

  @override
  String get deleteCareReminderTitle => '删除提醒';

  @override
  String get deleteCareReminderDescription => '删除后不会再触发这个提醒。';

  @override
  String get careReminderPermissionDeniedTitle => '开启提醒权限';

  @override
  String get careReminderPermissionDeniedDescription => '需要先开启以下权限，提醒才能稳定生效。';

  @override
  String get careReminderPermissionDeniedAction => '知道了';

  @override
  String get careReminderPermissionSettingsAction => '去开启';

  @override
  String get careReminderPermissionConfirmAction => '我已开启';

  @override
  String get careReminderPermissionNotification => '通知权限';

  @override
  String get careReminderPermissionNotificationDescription =>
      '允许陪它呀在到点时显示提醒通知。';

  @override
  String get careReminderPermissionExactAlarm => '准时提醒权限';

  @override
  String get careReminderPermissionExactAlarmDescription =>
      '允许应用关闭后仍按设定时间触发提醒。';

  @override
  String get careReminderPermissionFullScreen => '锁屏弹窗权限';

  @override
  String get careReminderPermissionFullScreenDescription =>
      '允许强提醒在锁屏时以闹钟弹窗方式显示。';

  @override
  String get careReminderPermissionBattery => '电池无限制';

  @override
  String get careReminderPermissionBatteryDescription => '避免系统在后台延迟或拦截提醒。';

  @override
  String get careReminderPermissionAutoStart => '自启动权限';

  @override
  String get careReminderPermissionAutoStartDescription =>
      '打开系统设置后，需要你手动允许陪它呀自启动；完成后回到这里确认。';

  @override
  String get careReminderBackgroundPermissionTitle => '保持提醒可靠';

  @override
  String get careReminderBackgroundPermissionDescription =>
      '如果希望应用关闭后仍能收到提醒，请在系统设置里允许陪它呀自启动，或关闭电池优化限制。';

  @override
  String get careReminderBackgroundPermissionLater => '稍后';

  @override
  String get careReminderBackgroundPermissionAction => '开启自启动';

  @override
  String get careReminderPetRequired => '请先选择宠物';

  @override
  String get careReminderContentRequired => '请填写提醒内容';

  @override
  String get careReminderPendingTitle => '待提醒';

  @override
  String get careReminderRemindedTitle => '已提醒';

  @override
  String get emptyRemindedCareRemindersDescription => '到点后的一次性提醒会显示在这里。';

  @override
  String get emptyCareRemindersTitle => '还没有提醒';

  @override
  String get emptyCareRemindersDescription => '添加喂药、喂食、疫苗等未来提醒，首页会展示最近要做的照护。';

  @override
  String get careReminderNoPetsTitle => '先添加宠物';

  @override
  String get careReminderNoPetsDescription => '添加宠物后才能设置喂药、喂食、疫苗等提醒。';

  @override
  String get careReminderAddPetAction => '去添加';

  @override
  String careReminderDueToday(Object time) {
    return '今天 $time';
  }

  @override
  String careReminderDueTomorrow(Object time) {
    return '明天 $time';
  }

  @override
  String careReminderDueDate(Object date, Object time) {
    return '$date $time';
  }

  @override
  String get careTypeMedicine => '喂药';

  @override
  String get careRecordTitle => '记一笔照护';

  @override
  String get careRecordPetLabel => '选择宠物';

  @override
  String get careRecordTypeTitle => '照护类型';

  @override
  String get careRecordDetailLabel => '记录内容';

  @override
  String get careRecordDetailHint => '例如：鸡胸肉 60g';

  @override
  String get careRecordNoteLabel => '备注（选填）';

  @override
  String get careRecordNoteHint => '例如：食欲正常，精神很好';

  @override
  String get careRecordSaveSuccess => '照护记录已保存';

  @override
  String get careRecordPetRequired => '请先选择宠物';

  @override
  String get careRecordDetailRequired => '请填写记录内容';

  @override
  String get careRecordNoPetsTitle => '先添加宠物';

  @override
  String get careRecordNoPetsDescription => '添加宠物后才能记录喂食、驱虫、洗澡、疫苗和体重变化。';

  @override
  String get careRecordAddPetAction => '去添加';

  @override
  String get careTypeFeeding => '喂食';

  @override
  String get careTypeDeworming => '驱虫';

  @override
  String get careTypeBath => '洗澡';

  @override
  String get careTypeVaccine => '疫苗';

  @override
  String get careTypeWeight => '体重';

  @override
  String get careRecordHistoryTitle => '最近记录';

  @override
  String get emptyCareRecordsTitle => '还没有照护记录';

  @override
  String get emptyCareRecordsDescription => '记一笔用于记录已经完成的照护；要安排未来事项，请使用加提醒。';

  @override
  String careRecordTimeToday(Object time) {
    return '今天 $time';
  }

  @override
  String careRecordTimeDate(Object date, Object time) {
    return '$date $time';
  }

  @override
  String get addPetTitle => '添加宠物';

  @override
  String stepProgress(int current, int total) {
    return '第 $current 步 / $total';
  }

  @override
  String get avatarStepLabel => '头像';

  @override
  String get nameStepLabel => '名称';

  @override
  String get kindStepLabel => '种类';

  @override
  String get ageStepLabel => '年龄';

  @override
  String get reminderStepLabel => '备注';

  @override
  String get back => '上一步';

  @override
  String get cancel => '取消';

  @override
  String get edit => '编辑';

  @override
  String get delete => '删除';

  @override
  String get clear => '清除';

  @override
  String get stopAlarm => '停止闹钟';

  @override
  String get snoozeReminder => '稍后提醒';

  @override
  String get loadMore => '加载更多';

  @override
  String get toTop => '到顶';

  @override
  String get clearRemindedCareReminders => '清除已提醒';

  @override
  String get clearRemindedCareRemindersTitle => '清除已提醒？';

  @override
  String get clearRemindedCareRemindersDescription => '会删除所有已提醒记录，此操作无法撤销。';

  @override
  String get noMoreRemindedCareReminders => '没有更多已提醒';

  @override
  String get next => '下一步';

  @override
  String get save => '保存';

  @override
  String get petNameStepTitle => '它叫什么名字？';

  @override
  String get petNameStepSubtitle => '名字会显示在首页宠物卡片上。';

  @override
  String get petNameLabel => '宠物名称';

  @override
  String get petNameHint => '例如：奶盖';

  @override
  String get petKindStepTitle => '它是什么类型？';

  @override
  String get petKindStepSubtitle => '先选择猫、狗或其他宠物，再选择具体品种或类型。';

  @override
  String get petKindLabel => '宠物种类';

  @override
  String get petSpeciesTitle => '宠物类型';

  @override
  String get petBreedTitle => '品种或类型';

  @override
  String get catSpecies => '猫';

  @override
  String get dogSpecies => '狗';

  @override
  String get rabbitSpecies => '兔';

  @override
  String get hamsterSpecies => '仓鼠';

  @override
  String get birdSpecies => '鸟';

  @override
  String get reptileSpecies => '爬宠';

  @override
  String get aquaticSpecies => '水族';

  @override
  String get otherSpecies => '其他';

  @override
  String selectSpeciesSemantics(Object label) {
    return '选择$label类型';
  }

  @override
  String get breedBritishShorthair => '英短';

  @override
  String get breedAmericanShorthair => '美短';

  @override
  String get breedRagdoll => '布偶';

  @override
  String get breedOrangeCat => '橘猫';

  @override
  String get breedSiamese => '暹罗';

  @override
  String get breedMaineCoon => '缅因';

  @override
  String get breedPersian => '波斯';

  @override
  String get breedSphynx => '无毛猫';

  @override
  String get breedDevonRex => '德文卷毛';

  @override
  String get breedNorwegianForest => '挪威森林';

  @override
  String get breedMixedCat => '串串猫';

  @override
  String get breedOtherCat => '其他猫';

  @override
  String get breedCorgi => '柯基';

  @override
  String get breedGoldenRetriever => '金毛';

  @override
  String get breedPoodle => '泰迪';

  @override
  String get breedShibaInu => '柴犬';

  @override
  String get breedBorderCollie => '边牧';

  @override
  String get breedLabrador => '拉布拉多';

  @override
  String get breedHusky => '哈士奇';

  @override
  String get breedSamoyed => '萨摩耶';

  @override
  String get breedPomeranian => '博美';

  @override
  String get breedFrenchBulldog => '法斗';

  @override
  String get breedGermanShepherd => '德牧';

  @override
  String get breedMixedDog => '串串';

  @override
  String get breedOtherDog => '其他狗';

  @override
  String get breedDwarfRabbit => '侏儒兔';

  @override
  String get breedLopRabbit => '垂耳兔';

  @override
  String get breedAngoraRabbit => '安哥拉兔';

  @override
  String get breedLionheadRabbit => '狮子兔';

  @override
  String get breedDutchRabbit => '荷兰兔';

  @override
  String get breedOtherRabbit => '其他兔';

  @override
  String get breedSyrianHamster => '金丝熊';

  @override
  String get breedDwarfHamster => '侏儒仓鼠';

  @override
  String get breedRoborovskiHamster => '老公公';

  @override
  String get breedChineseHamster => '中国仓鼠';

  @override
  String get breedOtherHamster => '其他仓鼠';

  @override
  String get breedBudgie => '虎皮鹦鹉';

  @override
  String get breedCockatiel => '玄凤';

  @override
  String get breedLovebird => '牡丹鹦鹉';

  @override
  String get breedParrot => '鹦鹉';

  @override
  String get breedCanary => '金丝雀';

  @override
  String get breedFinch => '文鸟';

  @override
  String get breedOtherBird => '其他鸟';

  @override
  String get breedTurtle => '龟';

  @override
  String get breedLizard => '蜥蜴';

  @override
  String get breedGecko => '守宫';

  @override
  String get breedSnake => '蛇';

  @override
  String get breedBeardedDragon => '鬃狮蜥';

  @override
  String get breedOtherReptile => '其他爬宠';

  @override
  String get breedGoldfish => '金鱼';

  @override
  String get breedBetta => '斗鱼';

  @override
  String get breedGuppy => '孔雀鱼';

  @override
  String get breedKoi => '锦鲤';

  @override
  String get breedShrimp => '观赏虾';

  @override
  String get breedOtherAquatic => '其他水族';

  @override
  String get breedFerret => '雪貂';

  @override
  String get breedHedgehog => '刺猬';

  @override
  String get breedChinchilla => '龙猫';

  @override
  String get breedGuineaPig => '豚鼠';

  @override
  String get breedOtherPet => '其他宠物';

  @override
  String get petAgeStepTitle => '它多大了？';

  @override
  String get petAgeStepSubtitle => '上下滑动选择年龄。';

  @override
  String get petAgeLabel => '年龄';

  @override
  String get petAgeHint => '例如：2 岁 4 个月';

  @override
  String get nextCareStepTitle => '还有什么想备注？';

  @override
  String get nextCareStepSubtitle => '可以写习惯、性格、注意事项，也可以直接跳过。';

  @override
  String get nextCareLabel => '备注（选填）';

  @override
  String get nextCareHint => '例如：怕洗澡，喜欢鸡肉冻干';

  @override
  String get petNameRequired => '请填写宠物名称';

  @override
  String get petKindRequired => '请填写宠物种类';

  @override
  String get petAgeRequired => '请填写宠物年龄';

  @override
  String get ageYearsUnit => '岁';

  @override
  String get ageMonthsUnit => '个月';

  @override
  String get ageLessThanOneMonth => '未满 1 个月';

  @override
  String ageMonthsOnly(int months) {
    return '$months 个月';
  }

  @override
  String ageYearsOnly(int years) {
    return '$years 岁';
  }

  @override
  String ageYearsMonths(int years, int months) {
    return '$years 岁 $months 个月';
  }

  @override
  String get nextCareRequired => '请填写备注';

  @override
  String get noPetNote => '暂无备注';

  @override
  String get avatarPickFailed => '头像上传失败，请稍后再试';

  @override
  String get avatarStepTitle => '先选一个头像';

  @override
  String get avatarStepSubtitle => '可以从相册上传，也可以先用默认头像继续。';

  @override
  String get presetAvatarTitle => '预设头像';

  @override
  String get uploadAvatar => '上传宠物头像';

  @override
  String get uploadPhoto => '上传照片';

  @override
  String get useDefaultAvatar => '使用默认';

  @override
  String get avatarSelected => '已选择头像';

  @override
  String get uploadAvatarDescription => '支持从相册选择照片。';

  @override
  String get defaultAvatarDescription => '不上传时会自动使用默认头像。';

  @override
  String get avatarSelectedDescription => '保存后会显示在首页卡片。';

  @override
  String get upload => '上传';

  @override
  String get change => '更换';

  @override
  String get cropAvatarTitle => '裁剪头像';

  @override
  String get cropDone => '完成';

  @override
  String get cropCancel => '取消';

  @override
  String get defaultAvatar => '默认';

  @override
  String get catAvatar => '猫咪';

  @override
  String get dogAvatar => '狗狗';

  @override
  String get birdAvatar => '小鸟';

  @override
  String get otherAvatar => '其他';

  @override
  String selectAvatarSemantics(Object label) {
    return '选择$label头像';
  }
}
