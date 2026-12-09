// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline =>
      'ای میل سے سائن اِن، ابتدائی سیٹ اپ اور روزانہ ریکارڈ۔';

  @override
  String get connecting => 'کنیکٹ ہو رہا ہے...';

  @override
  String get continueAction => 'جاری رکھیں';

  @override
  String get login => 'سائن اِن';

  @override
  String get logout => 'سائن آؤٹ';

  @override
  String get email => 'ای میل';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'کوڈ بھیجیں';

  @override
  String get verificationCode => 'تصدیقی کوڈ';

  @override
  String get verifyAndLogin => 'تصدیق کریں اور سائن اِن کریں';

  @override
  String get resendCode => 'دوبارہ بھیجیں';

  @override
  String get verifyEmail => 'ای میل کی تصدیق';

  @override
  String get enterEmail => 'ای میل درج کریں';

  @override
  String get editEmail => 'ترمیم';

  @override
  String get clearEmail => 'ای میل صاف کریں';

  @override
  String get enterCode => 'تصدیقی کوڈ درج کریں';

  @override
  String get codePlaceholder => '6 ہندسوں کا کوڈ درج کریں';

  @override
  String get pasteCode => 'کوڈ پیسٹ کریں';

  @override
  String get resendAvailable => 'اب آپ کوڈ دوبارہ بھیج سکتی ہیں';

  @override
  String resendCountdown(int seconds) {
    return '$seconds سیکنڈ میں دوبارہ بھیجیں';
  }

  @override
  String get devCode => 'ڈیولپمنٹ تصدیقی کوڈ';

  @override
  String get codeCopied => 'تصدیقی کوڈ کاپی ہو گیا';

  @override
  String get copyCode => 'کوڈ کاپی کریں';

  @override
  String get fillAndLogin => 'بھریں اور سائن اِن کریں';

  @override
  String get browseEncyclopedia => 'انسائیکلوپیڈیا دیکھیں';

  @override
  String get codeResent => 'نیا تصدیقی کوڈ بھیج دیا گیا ہے';

  @override
  String get clipboardCodeMissing => 'کلپ بورڈ میں 6 ہندسوں کا کوڈ نہیں ہے';

  @override
  String get emailCodeLogin => 'ای میل کوڈ سے سائن اِن';

  @override
  String get codeSentDescription =>
      'آپ کی ای میل پر 6 ہندسوں کا تصدیقی کوڈ بھیج دیا گیا ہے۔';

  @override
  String get verificationStep => 'تصدیق';

  @override
  String get sendCodeFailed =>
      'تصدیقی کوڈ نہیں بھیجا جا سکا۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get invalidOrExpiredCode =>
      'تصدیقی کوڈ غلط ہے یا اس کی میعاد ختم ہو چکی ہے۔';

  @override
  String get loginFailed => 'سائن اِن نہیں ہو سکا۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get unexpectedError => 'کچھ غلط ہو گیا۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get codeSentHint => 'اس ای میل پر کوڈ بھیج دیا گیا ہے۔';

  @override
  String get marketingHint => 'ہم تشہیری ای میلز نہیں بھیجتے۔';

  @override
  String get invalidEmail => 'درست ای میل ایڈریس درج کریں۔';

  @override
  String get invalidCode => '6 ہندسوں کا کوڈ درج کریں۔';

  @override
  String get loadFailed => 'لوڈ نہیں ہو سکا۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get homeTab => 'روزانہ';

  @override
  String get analysisTab => 'تجزیہ';

  @override
  String get encyclopediaTab => 'انسائیکلوپیڈیا';

  @override
  String get settingsTab => 'ترتیبات';

  @override
  String get homeTitle => 'روزانہ ریکارڈ';

  @override
  String get homeSubtitle =>
      'Taro ایپ کا ہلکا کارڈ لے آؤٹ اور نرم پس منظر برقرار رکھتا ہے۔';

  @override
  String get openOnboarding => 'ابتدائی سیٹ اپ جاری رکھیں';

  @override
  String get viewAnalysis => 'تجزیہ دیکھیں';

  @override
  String get todaySummary => 'آج';

  @override
  String get signedInAs => 'بطور سائن اِن';

  @override
  String get analysisTitle => 'تجزیہ';

  @override
  String get analysisSubtitle =>
      'ریکارڈز کو سائیکلز میں گروپ کیا جاتا ہے، رجحان اور خطرے کے اشاروں کے ساتھ۔';

  @override
  String get startAnalysis => 'تجزیہ شروع کریں';

  @override
  String get healthScore => 'صحت اسکور';

  @override
  String get cycleCount => 'سائیکلز کی تعداد';

  @override
  String get trend => 'رجحان';

  @override
  String get settingsTitle => 'ترتیبات';

  @override
  String get settingsSubtitle => 'اکاؤنٹ، رازداری اور ریکارڈ کی ترجیحات۔';

  @override
  String get signedInAccount => 'سائن اِن شدہ اکاؤنٹ';

  @override
  String get accountSection => 'اکاؤنٹ';

  @override
  String get privacyLanguageSection => 'رازداری اور زبان';

  @override
  String get recordDisplaySection => 'ریکارڈ کی نمائش';

  @override
  String get supportFeedbackSection => 'مدد اور رائے';

  @override
  String get nickname => 'عرفی نام';

  @override
  String get nicknameSaved => 'عرفی نام محفوظ ہو گیا';

  @override
  String get saving => 'محفوظ ہو رہا ہے...';

  @override
  String get saveNickname => 'عرفی نام محفوظ کریں';

  @override
  String get tamponHabit => 'میں ٹیمپون استعمال کرتی ہوں';

  @override
  String get tamponHabitHint =>
      'آپ کے اکاؤنٹ سے سنک ہوتا ہے اور طے کرتا ہے کہ ہوم پیج پر ٹیمپون ریکارڈ دکھایا جائے یا نہیں';

  @override
  String get showTamponRecords => 'ٹیمپون ریکارڈ دکھائیں';

  @override
  String get hideTamponRecords => 'ٹیمپون ریکارڈ چھپائیں';

  @override
  String researchConsent(Object status) {
    return 'تحقیق کے لیے رضامندی: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'تحقیقی رضامندی کی حیثیت: $status';
  }

  @override
  String get consentAgreed => 'منظور';

  @override
  String get consentDeclined => 'نامنظور';

  @override
  String get consentNotSet => 'طے نہیں';

  @override
  String get consentUnavailable => 'دستیاب نہیں';

  @override
  String get editResearchConsent => 'تحقیقی رضامندی میں ترمیم';

  @override
  String get savingPreferences => 'ترجیحات محفوظ ہو رہی ہیں...';

  @override
  String get preferencesSaveFailed =>
      'محفوظ نہیں ہو سکا۔ پچھلی ترتیبات بحال کر دی گئیں۔';

  @override
  String get displaySettingsSaved => 'نمائش کی ترتیبات محفوظ ہو گئیں';

  @override
  String get inputModeSaved => 'اندراج کا طریقہ محفوظ ہو گیا';

  @override
  String get showPadModule => 'سینیٹری پیڈ سیکشن دکھائیں';

  @override
  String get showPadModuleHint =>
      'صرف ہوم پیج کی نمائش پر اثر ڈالتا ہے، محفوظ شدہ ریکارڈز پر نہیں';

  @override
  String get showRealtimeBleeding => 'خون کی مقدار براہِ راست دکھائیں';

  @override
  String get showRealtimeBleedingHint =>
      'صرف خلاصہ چھپاتا ہے، ریکارڈز یا تجزیے پر کوئی اثر نہیں پڑتا';

  @override
  String get inputMode => 'اندراج کا طریقہ';

  @override
  String get inputModeHint =>
      'درست موڈ میں خون کی مقدار سلائیڈر سے طے کی جاتی ہے۔ فوری موڈ میں ٹیپ کر کے شامل کرنے والے بٹن استعمال ہوتے ہیں۔';

  @override
  String get padPrecisionMode => 'سینیٹری پیڈ درست موڈ';

  @override
  String get tamponPrecisionMode => 'ٹیمپون درست موڈ';

  @override
  String get dragSliderInput => 'ریکارڈ کرنے کے لیے سلائیڈر کھینچیں';

  @override
  String get quickButtonInput => 'فوری اضافے کے لیے بٹن ٹیپ کریں';

  @override
  String get padPrecisionPreview => 'سینیٹری پیڈ درست موڈ کا پیش منظر';

  @override
  String get tamponPrecisionPreview => 'ٹیمپون درست موڈ کا پیش منظر';

  @override
  String get previewSpecifications => 'سائز اور مقدار کا پیش منظر دیکھیں';

  @override
  String get previewTamponHeight =>
      'ماڈل اور جذب کی اونچائی کا پیش منظر دیکھیں';

  @override
  String get previewEnabledEffect => 'فعال موڈ کا پیش منظر';

  @override
  String get padPreviewTitle => 'سینیٹری پیڈ · درست موڈ کا پیش منظر';

  @override
  String get tamponPreviewTitle => 'ٹیمپون · درست موڈ کا پیش منظر';

  @override
  String get precisionEnabledCaption =>
      'درست اندراج فعال ہے۔ ہوم پیج پر بھی یہی سائز اور سلائیڈر استعمال ہوتے ہیں۔';

  @override
  String get tamponPrecisionEnabledCaption =>
      'درست اندراج فعال ہے۔ جذب کی اونچائی خون کی مقدار کے ساتھ بدلتی ہے۔';

  @override
  String get quickModeCaption =>
      'فوری موڈ فعال ہے۔ ہوم پیج پر سلائیڈر استعمال کرنے کے لیے درست موڈ فعال کریں۔';

  @override
  String get padUnit => 'mL / پیڈ';

  @override
  String get tamponUnit => 'mL / ٹیمپون';

  @override
  String get padLiner => 'پینٹی لائنر';

  @override
  String get padDay => 'دن';

  @override
  String get padNight => 'رات';

  @override
  String get padPants => 'پیریڈ انڈرویئر';

  @override
  String get tamponMini => 'منی';

  @override
  String get tamponRegular => 'ریگولر';

  @override
  String get tamponLarge => 'لارج';

  @override
  String get tamponSuper => 'سپر';

  @override
  String get pad => 'سینیٹری پیڈ';

  @override
  String get tampon => 'ٹیمپون';

  @override
  String bleedingVolume(Object volume) {
    return 'مقدار $volume';
  }

  @override
  String get volumeLow => 'کم';

  @override
  String get volumeMedium => 'درمیانی';

  @override
  String get volumeHigh => 'زیادہ';

  @override
  String get preview => 'پیش منظر';

  @override
  String get done => 'ہو گیا';

  @override
  String get submitFeedback => 'رائے بھیجیں';

  @override
  String get deleteAccount => 'اکاؤنٹ حذف کریں';

  @override
  String get deleteAccountDescription =>
      'اکاؤنٹ حذف کرنے سے آپ فوراً سائن آؤٹ ہو جائیں گی۔ اسی ای میل سے دوبارہ رجسٹر کرنے پر نیا اکاؤنٹ بنے گا اور موجودہ ڈیٹا بحال نہیں ہوگا۔';

  @override
  String get confirmCurrentEmail =>
      'حذف کی تصدیق کے لیے اپنی موجودہ ای میل درج کریں:';

  @override
  String get confirmEmail => 'ای میل کی تصدیق';

  @override
  String get deletingAccountState =>
      'آپ کا اکاؤنٹ حذف اور موجودہ سیشن ختم کیا جا رہا ہے...';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get deleting => 'حذف ہو رہا ہے...';

  @override
  String get confirmDelete => 'حذف کی تصدیق';

  @override
  String get confirmDeleteEmailError =>
      'حذف کی تصدیق کے لیے موجودہ سائن اِن شدہ ای میل درج کریں';

  @override
  String get accountDeleted =>
      'اکاؤنٹ حذف ہو گیا۔ دوبارہ رجسٹر کرنے پر نیا اکاؤنٹ بنے گا۔';

  @override
  String get guestBanner =>
      'مہمان موڈ: انسائیکلوپیڈیا دستیاب ہے، لیکن ریکارڈ اور تجزیے کے لیے سائن اِن ضروری ہے۔';

  @override
  String get goToLogin => 'سائن اِن';

  @override
  String get continueAfterLogin => 'سائن اِن کے بعد جاری رکھیں';

  @override
  String get loginRequired => 'یہ فیچر استعمال کرنے کے لیے سائن اِن کریں۔';

  @override
  String get loginBenefitDescription =>
      'روزانہ ریکارڈ محفوظ کرنے، تجزیہ دیکھنے اور مختلف آلات پر ڈیٹا سنک کرنے کے لیے سائن اِن کریں۔';

  @override
  String get loginBenefitRecords => 'آپ کے ریکارڈ محفوظ رہیں';

  @override
  String get loginBenefitAnalysis => 'سائیکل کا خودکار تجزیہ';

  @override
  String get loginBenefitSync => 'مختلف آلات پر سنک';

  @override
  String get browseFirst => 'پہلے دیکھ لوں';

  @override
  String get language => 'زبان';

  @override
  String get languageSystem => 'سسٹم کی زبان';

  @override
  String get languageZh => 'چینی';

  @override
  String get languageEn => 'انگریزی';

  @override
  String get apiBaseUrl => 'API بیس URL';

  @override
  String get copyTokenHint =>
      'Flutter کلائنٹ Bearer ٹوکن تصدیق استعمال کرتا ہے اور کوکیز پر انحصار نہیں کرتا۔';

  @override
  String get loggedOut => 'سائن آؤٹ ہو گیا';

  @override
  String get onboardingTitle => 'ابتدائی سیٹ اپ';

  @override
  String get onboardingSubtitle =>
      'ریپوزٹری میں ابتدائی سیٹ اپ کی مکمل APIs پہلے سے موجود ہیں۔ Flutter پہلے ایک عارضی صفحہ رکھتا ہے، پھر Taro کے فلو کی پیروی کر سکتا ہے۔';

  @override
  String get goToHome => 'ہوم پر جائیں';

  @override
  String get unknown => 'طے نہیں';

  @override
  String get authenticated => 'سائن اِن شدہ';

  @override
  String get notAuthenticated => 'سائن آؤٹ';

  @override
  String get useTampon => 'ٹیمپون سیکشن فعال کریں';

  @override
  String get refresh => 'ریفریش';

  @override
  String get loading => 'لوڈ ہو رہا ہے...';

  @override
  String get retry => 'دوبارہ کوشش کریں';

  @override
  String get guestGateTitle => 'سائن اِن ضروری ہے';

  @override
  String get guestGateDescription =>
      'انسائیکلوپیڈیا سب کے لیے ہے۔ ریکارڈ، تجزیہ اور ترتیبات کے لیے سائن اِن ضروری ہے۔';

  @override
  String get backToEncyclopedia => 'انسائیکلوپیڈیا پر واپس';

  @override
  String get feedbackTitle => 'رائے';

  @override
  String get feedbackType => 'مسئلے کی قسم';

  @override
  String get feedbackBug => 'خرابی';

  @override
  String get feedbackExperience => 'استعمال میں آسانی';

  @override
  String get feedbackFeature => 'فیچر کی درخواست';

  @override
  String get feedbackContent => 'مواد';

  @override
  String get feedbackOther => 'دیگر';

  @override
  String get feedbackSubmitted => 'بھیج دیا گیا';

  @override
  String get feedbackDraftRestored => 'پچھلا مسودہ بحال کر دیا گیا';

  @override
  String get feedbackDraftHint => 'مسودہ خود بخود محفوظ ہوتا ہے';

  @override
  String feedbackDraftSaved(Object time) {
    return 'مسودہ محفوظ ہوا $time';
  }

  @override
  String get feedbackDescription => 'تفصیل';

  @override
  String get feedbackDescriptionHint =>
      'بتائیں آپ نے کیا کیا، کیا توقع تھی اور کیا نظر آیا';

  @override
  String get feedbackSpecificHint => 'واضح تفصیلات ہمیں جانچ میں مدد دیتی ہیں';

  @override
  String get feedbackMinimumHint => 'کم از کم 5 حروف درج کریں';

  @override
  String get feedbackContact => 'رابطہ (اختیاری)';

  @override
  String get feedbackContactHint => 'ای میل / WeChat / فون';

  @override
  String get submitting => 'بھیجا جا رہا ہے...';

  @override
  String get cycleDetail => 'سائیکل کی تفصیلات';

  @override
  String get cycleShareCopied => 'سائیکل شیئر کا راستہ کاپی ہو گیا';

  @override
  String get cycleSummaryCopied => 'سائیکل کا خلاصہ کاپی ہو گیا';

  @override
  String get copyCycleSummary => 'سائیکل کا خلاصہ کاپی کریں';

  @override
  String get explanationLinkCopied => 'وضاحت کا لنک کاپی ہو گیا';

  @override
  String get dailyDetails => 'روزانہ تفصیلات';

  @override
  String get noBleedingDays =>
      'اس سائیکل میں خون آنے کا کوئی دن ریکارڈ نہیں ہوا۔';

  @override
  String get productSettlement => 'مصنوعات کا خلاصہ';

  @override
  String get cycleLoadFailed => 'سائیکل کی تفصیلات لوڈ نہیں ہو سکیں';

  @override
  String daysAndVolume(Object days, Object volume) {
    return '$days دن · ${volume}mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'رنگ $color · لوتھڑے $clot · علامات $symptoms';
  }

  @override
  String get notRecorded => 'ریکارڈ نہیں';

  @override
  String get level => 'سطح';

  @override
  String get distribution => 'تقسیم';

  @override
  String get color => 'رنگ';

  @override
  String get clot => 'لوتھڑے';

  @override
  String get distributionAbnormal => 'تقسیم توجہ طلب';

  @override
  String get colorAbnormal => 'رنگ توجہ طلب';

  @override
  String get clotAbnormal => 'لوتھڑے توجہ طلب';

  @override
  String get trendStable => 'مجموعی رجحان مستحکم ہے';

  @override
  String summaryHighlights(Object highlights) {
    return 'اہم نکات: $highlights';
  }

  @override
  String get encyclopediaTitle => 'انسائیکلوپیڈیا';

  @override
  String get encyclopediaSubtitle => 'مقدار، خطرات اور تبدیلیوں کو سمجھیں۔';

  @override
  String get encyclopediaNote => 'صحت نوٹ';

  @override
  String get encyclopediaHeroTitle => 'ماہواری کی مقدار کو واضح بنائیں';

  @override
  String get encyclopediaHeroBody =>
      'خون کی مقدار کو سمجھا اور اندازہ لگایا جا سکتا ہے۔ یہ صحت کی ایک حقیقی علامت ہے۔';

  @override
  String get copiedLink => 'لنک کاپی ہو گیا';

  @override
  String get collapse => 'سمیٹیں';

  @override
  String get expand => 'پھیلائیں';

  @override
  String get keyPoints => 'اہم نکات';

  @override
  String get redFlags => 'انتباہی علامات';

  @override
  String get kbVitalTag => 'ریکارڈ';

  @override
  String get kbVitalTitle => 'ماہواری ایک اہم حیاتیاتی علامت ہے';

  @override
  String get kbVitalLead =>
      'سائیکل کا وقت، مقدار، رنگ، درد اور خون آنے کا انداز، سب اشارے دیتے ہیں۔';

  @override
  String get kbVitalBody1 =>
      'ہر ماہواری کو صحت کی ماہانہ تصویر سمجھیں تاکہ زیادہ خون، خون کی کمی کا خطرہ یا مسلسل درد جلد پہچانا جا سکے۔';

  @override
  String get kbVitalBody2 =>
      'باقاعدہ ریکارڈ مبہم علامات کو قابلِ موازنہ ڈیٹا میں بدل دیتا ہے جس پر آپ ڈاکٹر سے بات کر سکتی ہیں۔';

  @override
  String get kbVitalBullet1 =>
      'تبدیلیوں کو ریکارڈ کریں تاکہ انہیں صاف دیکھ سکیں، بے فکری سے';

  @override
  String get kbVitalBullet2 => 'ایک غیر معمولی دن سے زیادہ اہم مجموعی انداز ہے';

  @override
  String get kbVitalBullet3 => 'واضح بیان بہتر فیصلوں میں مدد دیتا ہے';

  @override
  String get kbNormalTag => 'بنیادی باتیں';

  @override
  String get kbNormalTitle => 'معمول کی حد جانیں تاکہ تبدیلیاں پہچان سکیں';

  @override
  String get kbNormalLead => 'ماہواری صرف آنے یا نہ آنے کا نام نہیں۔';

  @override
  String get kbNormalBody =>
      'وقت، دورانیہ، مقدار، لوتھڑے، رنگ اور درد کو ایک ساتھ دیکھیں۔ اچانک تبدیلیاں توجہ کی مستحق ہیں۔';

  @override
  String get kbNormalBullet1 =>
      '21-35 دن کے سائیکل عام ہیں؛ اصل اہمیت آپ کے اپنے انداز کی ہے';

  @override
  String get kbNormalBullet2 =>
      'ماہواری عموماً 3-7 دن رہتی ہے؛ 8 دن سے زیادہ خون آنا طویل ماہواری ہے اور توجہ کا متقاضی ہے';

  @override
  String get kbNormalBullet3 =>
      'ہر سائیکل میں 20-80mL عام ہے؛ اس سے بہت زیادہ خطرے کی علامت ہو سکتی ہے';

  @override
  String get kbNormalBullet4 =>
      'بار بار بڑے لوتھڑے، تھکن، چکر یا رات کو رساؤ ریکارڈ کرنے کے قابل ہیں';

  @override
  String get kbRiskTag => 'خطرہ';

  @override
  String get kbRiskTitle => 'زیادہ خون آنے کو نظر انداز کرنا آسان ہے';

  @override
  String get kbRiskLead =>
      'زیادہ خون آنا بہتر صحت کی علامت نہیں، اور اسے نظر انداز نہیں کرنا چاہیے۔';

  @override
  String get kbRiskBody =>
      'توجہ دیں اگر بار بار پروڈکٹ بدلنی پڑے، نیند یا کام متاثر ہو، یا تھکن اور چکر آئیں۔';

  @override
  String get kbRiskFlag1 => 'کئی گھنٹوں تک ہر گھنٹے ایک پیڈ یا ٹیمپون بھر جانا';

  @override
  String get kbRiskFlag2 =>
      'رات کو پروڈکٹ بدلنا یا ایک ساتھ کئی پروڈکٹس استعمال کرنا';

  @override
  String get kbRiskFlag3 => '7 دن سے زیادہ خون آنا جو روزمرہ زندگی متاثر کرے';

  @override
  String get kbRiskFlag4 => 'تھکن، چکر، دل کی دھڑکن تیز ہونا یا سانس پھولنا';

  @override
  String get kbTrackTag => 'چیک لسٹ';

  @override
  String get kbTrackTitle => '6 مفید پہلو ریکارڈ کریں';

  @override
  String get kbTrackLead => 'چند باقاعدہ ریکارڈز کافی ہیں۔';

  @override
  String get kbTrackBody =>
      'یہ پہلو رجحان کے تجزیے اور خطرے کی اطلاعات میں مدد دیتے ہیں۔';

  @override
  String get kbTrackBullet1 => 'شروع کی تاریخ، ختم ہونے کی تاریخ اور دورانیہ';

  @override
  String get kbTrackBullet2 => 'روزانہ مقدار یا پروڈکٹ بدلنے کی تعداد';

  @override
  String get kbTrackBullet3 => 'رنگ اور لوتھڑے';

  @override
  String get kbTrackBullet4 => 'درد کی شدت اور دوا کا استعمال';

  @override
  String get kbTrackBullet5 => 'ماہواری کے علاوہ خون آنا';

  @override
  String get kbTrackBullet6 => 'توانائی اور نیند میں تبدیلیاں';

  @override
  String get homeSubtitleActive =>
      'روزانہ ریکارڈ کریں۔ مسودے خود بخود محفوظ ہوتے ہیں۔';

  @override
  String get firstDayGuide =>
      'آپ کی تازہ ترین شروع کی تاریخ پر لے آئے ہیں۔ پہلے اس دن کا ریکارڈ درج کریں۔';

  @override
  String get earliestDateReached => 'سب سے پرانی تاریخ آ گئی';

  @override
  String get todayReached => 'آپ پہلے ہی آج پر ہیں';

  @override
  String deletedEvent(Object target) {
    return '$target حذف ہو گیا';
  }

  @override
  String get undo => 'واپس کریں';

  @override
  String get editEvent => 'ایونٹ میں ترمیم';

  @override
  String get padType => 'پیڈ کی قسم';

  @override
  String get tamponModel => 'ٹیمپون ماڈل';

  @override
  String get clotType => 'لوتھڑے کی قسم';

  @override
  String get smallClot => 'چھوٹا لوتھڑا';

  @override
  String get largeClot => 'بڑا لوتھڑا';

  @override
  String get delete => 'حذف کریں';

  @override
  String get saveChanges => 'تبدیلیاں محفوظ کریں';

  @override
  String get recordSaved => 'ریکارڈ محفوظ ہو گیا';

  @override
  String get recordSaveFailedDraftKept =>
      'بھیجا نہیں جا سکا۔ تبدیلیاں آپ کے مقامی مسودے میں محفوظ ہیں۔';

  @override
  String get recentDays => 'گزشتہ 14 دن';

  @override
  String get dateStripHint =>
      'تاریخ بدلنے کے لیے ٹیپ کریں۔ نقطے رنگ اور اعداد مقدار دکھاتے ہیں۔';

  @override
  String get previousDay => 'پچھلا دن';

  @override
  String get nextDay => 'اگلا دن';

  @override
  String get today => 'آج';

  @override
  String get switching => 'بدل رہا ہے';

  @override
  String get todayLimit => 'آج تک پہنچ گئیں';

  @override
  String get markColorAndClots => 'رنگ اور لوتھڑے نشان زد کریں';

  @override
  String get colorAndSymptoms => 'رنگ اور علامات';

  @override
  String get addSmallClot => '+ چھوٹا لوتھڑا';

  @override
  String get addLargeClot => '+ بڑا لوتھڑا';

  @override
  String get recordedItems => 'ریکارڈ شدہ اشیاء';

  @override
  String get todayRecords => 'آج کے ریکارڈز';

  @override
  String get noRecordsToday => 'آج ابھی کوئی ریکارڈ نہیں۔';

  @override
  String get saveRecord => 'ریکارڈ محفوظ کریں';

  @override
  String get synced => 'سنک ہو گیا';

  @override
  String symptomEvent(Object name) {
    return 'علامت · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'پیڈ · $type · ${volume}mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'ٹیمپون · $model · ${volume}mL';
  }

  @override
  String quotedEvent(Object name) {
    return '“$name”';
  }

  @override
  String get symptom => 'علامت';

  @override
  String get padRecord => 'پیڈ ریکارڈ';

  @override
  String get tamponRecord => 'ٹیمپون ریکارڈ';

  @override
  String get colorPink => 'گلابی';

  @override
  String get colorRed => 'سرخ';

  @override
  String get colorRust => 'زنگ آلود';

  @override
  String get colorDark => 'گہرا سرخ';

  @override
  String get colorBrown => 'بھورا';

  @override
  String get draftPending => 'مسودہ زیرِ التوا';

  @override
  String todayTotal(Object volume) {
    return 'آج کا کل ${volume}mL';
  }

  @override
  String get realtimeVolumeHidden => 'براہِ راست مقدار پوشیدہ ہے';

  @override
  String get clotEstimate => 'لوتھڑوں کا اندازہ';

  @override
  String get syncing => 'سنک ہو رہا ہے';

  @override
  String draftSavedAt(Object time) {
    return 'مسودہ محفوظ ہوا $time';
  }

  @override
  String syncedAt(Object time) {
    return 'سنک ہوا $time';
  }

  @override
  String get cloudRecord => 'کلاؤڈ ریکارڈ';

  @override
  String get quickInput => 'فوری اضافہ';

  @override
  String get additionalInput => 'مزید شامل کریں';

  @override
  String get precisionInputHint => 'درست mL قدر منتخب کرنے کے لیے کھینچیں۔';

  @override
  String get quickInputHint => 'فوری اضافے کے لیے پہلے سے طے شدہ قدر ٹیپ کریں۔';

  @override
  String addVolume(Object volume) {
    return '${volume}mL شامل کریں';
  }

  @override
  String get tapToAdd => 'شامل کرنے کے لیے ٹیپ کریں';

  @override
  String get reviewBeforeSubmit => 'بھیجنے سے پہلے جائزہ لیں';

  @override
  String get submitAndStart => 'بھیجیں اور ریکارڈ شروع کریں';

  @override
  String completedProgress(Object current, Object total) {
    return 'مکمل $current/$total';
  }

  @override
  String get previousQuestion => 'پچھلا';

  @override
  String get skip => 'چھوڑیں';

  @override
  String get nextQuestion => 'اگلا';

  @override
  String get submittingShort => 'بھیجا جا رہا ہے';

  @override
  String get searchAndSelect => 'تلاش کریں اور منتخب کریں';

  @override
  String get uncertain => 'یقین نہیں';

  @override
  String get uncertainOrForgot => 'یقین نہیں / یاد نہیں';

  @override
  String get preferNotToSay => 'بتانا نہیں چاہتی';

  @override
  String get selectDate => 'تاریخ منتخب کریں';

  @override
  String get exactDate => 'درست تاریخ';

  @override
  String get yearMonthOnly => 'صرف سال اور مہینہ';

  @override
  String get year => 'سال';

  @override
  String get month => 'مہینہ';

  @override
  String get analysisSubtitleActive =>
      'خطرات اور سائیکل کی تبدیلیوں کا جائزہ لیں۔';

  @override
  String loadFailedWithError(Object error) {
    return 'لوڈ نہیں ہو سکا: $error';
  }

  @override
  String get priorityRisks => 'ترجیحی خطرات';

  @override
  String get allCycles => 'تمام سائیکلز';

  @override
  String get cycles => 'سائیکلز';

  @override
  String get noCycles => 'تجزیے کے لیے ابھی کوئی سائیکل دستیاب نہیں۔';

  @override
  String get moreCycles => 'مزید سائیکلز';

  @override
  String get riskLinkCopied => 'حوالے کا لنک کاپی ہو گیا';

  @override
  String get sharing => 'شیئر ہو رہا ہے...';

  @override
  String get share => 'شیئر کریں';

  @override
  String get scoreUnit => 'پوائنٹس';

  @override
  String get regularity => 'باقاعدگی';

  @override
  String get recentCycle => 'حالیہ سائیکل';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · $days دن · ${volume}mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · $days دن کا وقفہ';
  }

  @override
  String get sourceAcogVital => 'ACOG: ماہواری سائیکل بطور اہم حیاتیاتی علامت';

  @override
  String get sourceMayoCycle => 'Mayo Clinic: ماہواری سائیکل کی بنیادی باتیں';

  @override
  String get sourceCdcHeavy => 'CDC: ماہواری میں زیادہ خون آنا';

  @override
  String get sourceNhsHeavy => 'NHS: زیادہ خون والی ماہواری';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic: ماہواری میں زیادہ خون آنا';

  @override
  String get sourceWhoEndometriosis => 'WHO: اینڈومیٹرائیوسس';

  @override
  String get ritualRecordSavedTitle => 'ریکارڈ ہو گیا';

  @override
  String get ritualRecordSavedBody => 'آج کا جسمانی ڈیٹا محفوظ کر لیا گیا ہے۔';

  @override
  String get ritualFirstRecordTitle => 'آپ کا پہلا ریکارڈ';

  @override
  String get ritualFirstRecordBody =>
      'آپ کے جسمانی ڈیٹا کا آغاز یہیں سے ہوتا ہے۔ جاری رکھیں، انداز خود واضح ہوتے جائیں گے۔';

  @override
  String get ritualOnboardingTitle => 'آپ کا جسمانی پروفائل تیار ہے';

  @override
  String get ritualOnboardingBody =>
      'اب سے ہر اندراج آپ کو اپنے آپ کو تھوڑا اور بہتر سمجھنے میں مدد دے گا۔';

  @override
  String get suggestEntry => 'کوئی تجویز دیں';

  @override
  String get suggestBody =>
      'کچھ ٹھیک نہیں لگ رہا، یا کوئی فیچر چاہتی ہیں؟ ہماری ٹیم ہر پیغام پڑھتی ہے۔';

  @override
  String get suggestHint => 'اپنا خیال یا پیش آنے والا مسئلہ لکھیں…';

  @override
  String get suggestSend => 'بھیجیں';

  @override
  String get suggestThanks =>
      'آپ کی تجویز ٹیم تک پہنچ گئی۔ ہم ہر تجویز پڑھتے ہیں۔';

  @override
  String get suggestFailed => 'بھیجا نہیں جا سکا۔ براہ کرم دوبارہ کوشش کریں۔';
}
