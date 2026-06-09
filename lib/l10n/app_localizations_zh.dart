// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => '宠记';

  @override
  String get addPetTooltip => '添加宠物';

  @override
  String get todayCareTitle => '今天的照护';

  @override
  String get todayCareDescription => '记录喂食、驱虫、洗澡、疫苗和体重变化。';

  @override
  String loadFailed(Object error) {
    return '加载失败：$error';
  }

  @override
  String get quickRecord => '记一笔';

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
  String get reminderStepLabel => '提醒';

  @override
  String get back => '上一步';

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
  String get breedOtherDog => '其他狗';

  @override
  String get breedHamster => '仓鼠';

  @override
  String get breedRabbit => '兔子';

  @override
  String get breedBird => '鸟';

  @override
  String get breedTurtle => '龟';

  @override
  String get breedFish => '鱼';

  @override
  String get breedOtherPet => '其他宠物';

  @override
  String get petAgeStepTitle => '它多大了？';

  @override
  String get petAgeStepSubtitle => '用自然语言记录即可，后续可以再精细化。';

  @override
  String get petAgeLabel => '年龄';

  @override
  String get petAgeHint => '例如：2 岁 4 个月';

  @override
  String get nextCareStepTitle => '下一次要照护什么？';

  @override
  String get nextCareStepSubtitle => '先记录最近一项，之后可以继续补充。';

  @override
  String get nextCareLabel => '下一项照护提醒';

  @override
  String get nextCareHint => '例如：今晚 20:00 驱虫提醒';

  @override
  String get petNameRequired => '请填写宠物名称';

  @override
  String get petKindRequired => '请填写宠物种类';

  @override
  String get petAgeRequired => '请填写宠物年龄';

  @override
  String get nextCareRequired => '请填写下一项照护提醒';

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
