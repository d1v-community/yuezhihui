// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline =>
      'تسجيل الدخول بالبريد الإلكتروني، والإعداد الأولي، والتتبع اليومي.';

  @override
  String get connecting => 'جارٍ الاتصال...';

  @override
  String get continueAction => 'متابعة';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'إرسال الرمز';

  @override
  String get verificationCode => 'رمز التحقق';

  @override
  String get verifyAndLogin => 'تحقق وسجّلي الدخول';

  @override
  String get resendCode => 'إعادة الإرسال';

  @override
  String get verifyEmail => 'تأكيد البريد الإلكتروني';

  @override
  String get enterEmail => 'أدخلي البريد الإلكتروني';

  @override
  String get editEmail => 'تعديل';

  @override
  String get clearEmail => 'مسح البريد الإلكتروني';

  @override
  String get enterCode => 'أدخلي رمز التحقق';

  @override
  String get codePlaceholder => 'أدخلي الرمز المكوّن من 6 أرقام';

  @override
  String get pasteCode => 'لصق الرمز';

  @override
  String get resendAvailable => 'يمكنك إعادة إرسال الرمز الآن';

  @override
  String resendCountdown(int seconds) {
    return 'إعادة الإرسال بعد $seconds ث';
  }

  @override
  String get devCode => 'رمز التحقق لبيئة التطوير';

  @override
  String get codeCopied => 'تم نسخ رمز التحقق';

  @override
  String get copyCode => 'نسخ الرمز';

  @override
  String get fillAndLogin => 'تعبئة وتسجيل الدخول';

  @override
  String get browseEncyclopedia => 'تصفّح الموسوعة';

  @override
  String get codeResent => 'تم إرسال رمز تحقق جديد';

  @override
  String get clipboardCodeMissing => 'لا تحتوي الحافظة على رمز من 6 أرقام';

  @override
  String get emailCodeLogin => 'تسجيل الدخول برمز البريد الإلكتروني';

  @override
  String get codeSentDescription =>
      'تم إرسال رمز تحقق من 6 أرقام إلى بريدك الإلكتروني.';

  @override
  String get verificationStep => 'التحقق';

  @override
  String get sendCodeFailed =>
      'تعذّر إرسال رمز التحقق. يُرجى المحاولة مرة أخرى.';

  @override
  String get invalidOrExpiredCode => 'رمز التحقق غير صالح أو منتهي الصلاحية.';

  @override
  String get loginFailed => 'تعذّر تسجيل الدخول. يُرجى المحاولة مرة أخرى.';

  @override
  String get unexpectedError => 'حدث خطأ ما. يُرجى المحاولة مرة أخرى.';

  @override
  String get codeSentHint => 'تم إرسال رمز إلى هذا البريد الإلكتروني.';

  @override
  String get marketingHint => 'لا نرسل رسائل تسويقية.';

  @override
  String get invalidEmail => 'أدخلي عنوان بريد إلكتروني صالحًا.';

  @override
  String get invalidCode => 'أدخلي الرمز المكوّن من 6 أرقام.';

  @override
  String get loadFailed => 'تعذّر التحميل. يُرجى المحاولة مرة أخرى.';

  @override
  String get homeTab => 'اليوميات';

  @override
  String get analysisTab => 'التحليل';

  @override
  String get encyclopediaTab => 'الموسوعة';

  @override
  String get settingsTab => 'الإعدادات';

  @override
  String get homeTitle => 'التتبع اليومي';

  @override
  String get homeSubtitle =>
      'يحافظ على تصميم البطاقات الفاتح والخلفية الهادئة من تطبيق Taro.';

  @override
  String get openOnboarding => 'متابعة الإعداد الأولي';

  @override
  String get viewAnalysis => 'عرض التحليل';

  @override
  String get todaySummary => 'اليوم';

  @override
  String get signedInAs => 'مسجّلة الدخول باسم';

  @override
  String get analysisTitle => 'التحليل';

  @override
  String get analysisSubtitle =>
      'تُجمَّع السجلات في دورات مع مؤشرات للاتجاه والمخاطر.';

  @override
  String get startAnalysis => 'بدء التحليل';

  @override
  String get healthScore => 'مؤشر الصحة';

  @override
  String get cycleCount => 'عدد الدورات';

  @override
  String get trend => 'الاتجاه';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsSubtitle => 'الحساب والخصوصية وتفضيلات التتبع.';

  @override
  String get signedInAccount => 'الحساب المسجّل';

  @override
  String get accountSection => 'الحساب';

  @override
  String get privacyLanguageSection => 'الخصوصية واللغة';

  @override
  String get recordDisplaySection => 'عرض التتبع';

  @override
  String get supportFeedbackSection => 'الدعم والملاحظات';

  @override
  String get nickname => 'الاسم المستعار';

  @override
  String get nicknameSaved => 'تم حفظ الاسم المستعار';

  @override
  String get saving => 'جارٍ الحفظ...';

  @override
  String get saveNickname => 'حفظ الاسم المستعار';

  @override
  String get tamponHabit => 'أستخدم السدادات القطنية';

  @override
  String get tamponHabitHint =>
      'يُزامَن مع حسابك ويتحكم في ظهور تتبع السدادات القطنية في الصفحة الرئيسية';

  @override
  String get showTamponRecords => 'إظهار تتبع السدادات القطنية';

  @override
  String get hideTamponRecords => 'إخفاء تتبع السدادات القطنية';

  @override
  String researchConsent(Object status) {
    return 'الموافقة على البحث: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'حالة الموافقة على البحث: $status';
  }

  @override
  String get consentAgreed => 'موافقة';

  @override
  String get consentDeclined => 'مرفوضة';

  @override
  String get consentNotSet => 'غير محدد';

  @override
  String get consentUnavailable => 'غير متاح';

  @override
  String get editResearchConsent => 'تعديل الموافقة على البحث';

  @override
  String get savingPreferences => 'جارٍ حفظ التفضيلات...';

  @override
  String get preferencesSaveFailed =>
      'تعذّر الحفظ. تمت استعادة الإعدادات السابقة.';

  @override
  String get displaySettingsSaved => 'تم حفظ إعدادات العرض';

  @override
  String get inputModeSaved => 'تم حفظ طريقة الإدخال';

  @override
  String get showPadModule => 'إظهار قسم الفوط الصحية';

  @override
  String get showPadModuleHint =>
      'يؤثر في عرض الصفحة الرئيسية فقط، وليس في السجلات المحفوظة';

  @override
  String get showRealtimeBleeding => 'إظهار كمية النزيف لحظيًا';

  @override
  String get showRealtimeBleedingHint =>
      'يُخفي الملخص فقط، دون التأثير في السجلات أو التحليل';

  @override
  String get inputMode => 'طريقة الإدخال';

  @override
  String get inputModeHint =>
      'يستخدم الوضع الدقيق شريط تمرير لتحديد كمية النزيف، ويستخدم الوضع السريع أزرارًا للإضافة بلمسة.';

  @override
  String get padPrecisionMode => 'الوضع الدقيق للفوط الصحية';

  @override
  String get tamponPrecisionMode => 'الوضع الدقيق للسدادات القطنية';

  @override
  String get dragSliderInput => 'اسحبي شريط التمرير للتسجيل';

  @override
  String get quickButtonInput => 'المسي زرًا للإضافة السريعة';

  @override
  String get padPrecisionPreview => 'معاينة الوضع الدقيق للفوط الصحية';

  @override
  String get tamponPrecisionPreview => 'معاينة الوضع الدقيق للسدادات القطنية';

  @override
  String get previewSpecifications => 'عرض المقاسات ومعاينة الكمية';

  @override
  String get previewTamponHeight => 'عرض الطراز ومعاينة ارتفاع التشبّع';

  @override
  String get previewEnabledEffect => 'معاينة الوضع المفعّل';

  @override
  String get padPreviewTitle => 'الفوط الصحية · معاينة الوضع الدقيق';

  @override
  String get tamponPreviewTitle => 'السدادات القطنية · معاينة الوضع الدقيق';

  @override
  String get precisionEnabledCaption =>
      'تم تفعيل الإدخال الدقيق. تستخدم الصفحة الرئيسية المقاسات وشريط التمرير نفسيهما.';

  @override
  String get tamponPrecisionEnabledCaption =>
      'تم تفعيل الإدخال الدقيق. يتغير ارتفاع التشبّع بحسب كمية النزيف.';

  @override
  String get quickModeCaption =>
      'الوضع السريع مفعّل. فعّلي الوضع الدقيق لاستخدام شريط التمرير في الصفحة الرئيسية.';

  @override
  String get padUnit => 'mL / فوطة';

  @override
  String get tamponUnit => 'mL / سدادة';

  @override
  String get padLiner => 'فوطة يومية رقيقة';

  @override
  String get padDay => 'نهارية';

  @override
  String get padNight => 'ليلية';

  @override
  String get padPants => 'سروال الدورة';

  @override
  String get tamponMini => 'صغيرة';

  @override
  String get tamponRegular => 'عادية';

  @override
  String get tamponLarge => 'كبيرة';

  @override
  String get tamponSuper => 'فائقة';

  @override
  String get pad => 'فوطة صحية';

  @override
  String get tampon => 'سدادة قطنية';

  @override
  String bleedingVolume(Object volume) {
    return 'الكمية $volume';
  }

  @override
  String get volumeLow => 'قليلة';

  @override
  String get volumeMedium => 'متوسطة';

  @override
  String get volumeHigh => 'غزيرة';

  @override
  String get preview => 'معاينة';

  @override
  String get done => 'تم';

  @override
  String get submitFeedback => 'إرسال ملاحظات';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get deleteAccountDescription =>
      'يؤدي حذف حسابك إلى تسجيل خروجك فورًا. التسجيل مجددًا بالبريد الإلكتروني نفسه يُنشئ حسابًا جديدًا ولا يستعيد البيانات الحالية.';

  @override
  String get confirmCurrentEmail =>
      'أدخلي بريدك الإلكتروني الحالي لتأكيد الحذف:';

  @override
  String get confirmEmail => 'تأكيد البريد الإلكتروني';

  @override
  String get deletingAccountState => 'جارٍ حذف حسابك وإنهاء الجلسة الحالية...';

  @override
  String get cancel => 'إلغاء';

  @override
  String get deleting => 'جارٍ الحذف...';

  @override
  String get confirmDelete => 'تأكيد الحذف';

  @override
  String get confirmDeleteEmailError =>
      'أدخلي البريد الإلكتروني المسجّل حاليًا لتأكيد الحذف';

  @override
  String get accountDeleted =>
      'تم حذف الحساب. التسجيل مجددًا يُنشئ حسابًا جديدًا.';

  @override
  String get guestBanner =>
      'وضع الضيف: محتوى الموسوعة متاح، لكن التتبع والتحليل يتطلبان تسجيل الدخول.';

  @override
  String get goToLogin => 'تسجيل الدخول';

  @override
  String get continueAfterLogin => 'المتابعة بعد تسجيل الدخول';

  @override
  String get loginRequired => 'سجّلي الدخول لاستخدام هذه الميزة.';

  @override
  String get loginBenefitDescription =>
      'سجّلي الدخول لحفظ السجلات اليومية وعرض التحليل ومزامنة البيانات بين الأجهزة.';

  @override
  String get loginBenefitRecords => 'حافظي على سجلاتك بأمان';

  @override
  String get loginBenefitAnalysis => 'إنشاء تحليل الدورة تلقائيًا';

  @override
  String get loginBenefitSync => 'المزامنة بين الأجهزة';

  @override
  String get browseFirst => 'التصفح أولًا';

  @override
  String get language => 'اللغة';

  @override
  String get languageSystem => 'لغة النظام';

  @override
  String get languageZh => 'الصينية';

  @override
  String get languageEn => 'الإنجليزية';

  @override
  String get apiBaseUrl => 'عنوان URL الأساسي لواجهة API';

  @override
  String get copyTokenHint =>
      'يستخدم تطبيق Flutter مصادقة رمز Bearer ولا يعتمد على ملفات تعريف الارتباط.';

  @override
  String get loggedOut => 'تم تسجيل الخروج';

  @override
  String get onboardingTitle => 'الإعداد الأولي';

  @override
  String get onboardingSubtitle =>
      'يحتوي المستودع بالفعل على واجهات API كاملة للإعداد الأولي. يحتفظ Flutter بصفحة مؤقتة أولًا، ثم يمكنه اتباع مسار Taro.';

  @override
  String get goToHome => 'الذهاب إلى الرئيسية';

  @override
  String get unknown => 'غير محدد';

  @override
  String get authenticated => 'مسجّلة الدخول';

  @override
  String get notAuthenticated => 'غير مسجّلة الدخول';

  @override
  String get useTampon => 'تفعيل قسم السدادات القطنية';

  @override
  String get refresh => 'تحديث';

  @override
  String get loading => 'جارٍ التحميل...';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get guestGateTitle => 'يلزم تسجيل الدخول';

  @override
  String get guestGateDescription =>
      'محتوى الموسوعة متاح للجميع. التتبع والتحليل والإعدادات تتطلب تسجيل الدخول.';

  @override
  String get backToEncyclopedia => 'العودة إلى الموسوعة';

  @override
  String get feedbackTitle => 'الملاحظات';

  @override
  String get feedbackType => 'نوع المشكلة';

  @override
  String get feedbackBug => 'خلل';

  @override
  String get feedbackExperience => 'سهولة الاستخدام';

  @override
  String get feedbackFeature => 'طلب ميزة';

  @override
  String get feedbackContent => 'المحتوى';

  @override
  String get feedbackOther => 'أخرى';

  @override
  String get feedbackSubmitted => 'تم الإرسال';

  @override
  String get feedbackDraftRestored => 'تمت استعادة المسودة السابقة';

  @override
  String get feedbackDraftHint => 'تُحفظ المسودة تلقائيًا';

  @override
  String feedbackDraftSaved(Object time) {
    return 'تم حفظ المسودة $time';
  }

  @override
  String get feedbackDescription => 'الوصف';

  @override
  String get feedbackDescriptionHint =>
      'صفي ما فعلتِه، وما توقعتِه، وما ظهر لك';

  @override
  String get feedbackSpecificHint => 'التفاصيل المحددة تساعدنا على التحقق';

  @override
  String get feedbackMinimumHint => 'أدخلي 5 أحرف على الأقل';

  @override
  String get feedbackContact => 'وسيلة التواصل (اختياري)';

  @override
  String get feedbackContactHint => 'البريد الإلكتروني / WeChat / الهاتف';

  @override
  String get submitting => 'جارٍ الإرسال...';

  @override
  String get cycleDetail => 'تفاصيل الدورة';

  @override
  String get cycleShareCopied => 'تم نسخ مسار مشاركة الدورة';

  @override
  String get cycleSummaryCopied => 'تم نسخ ملخص الدورة';

  @override
  String get copyCycleSummary => 'نسخ ملخص الدورة';

  @override
  String get explanationLinkCopied => 'تم نسخ رابط الشرح';

  @override
  String get dailyDetails => 'التفاصيل اليومية';

  @override
  String get noBleedingDays => 'لا توجد أيام نزيف مسجّلة لهذه الدورة.';

  @override
  String get productSettlement => 'ملخص المنتجات';

  @override
  String get cycleLoadFailed => 'تعذّر تحميل تفاصيل الدورة';

  @override
  String daysAndVolume(Object days, Object volume) {
    return '$days أيام · ${volume}mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'اللون $color · الجلطات $clot · الأعراض $symptoms';
  }

  @override
  String get notRecorded => 'غير مسجّل';

  @override
  String get level => 'المستوى';

  @override
  String get distribution => 'التوزيع';

  @override
  String get color => 'اللون';

  @override
  String get clot => 'الجلطات';

  @override
  String get distributionAbnormal => 'توزيع يستدعي الانتباه';

  @override
  String get colorAbnormal => 'لون يستدعي الانتباه';

  @override
  String get clotAbnormal => 'جلطات تستدعي الانتباه';

  @override
  String get trendStable => 'الاتجاه العام مستقر';

  @override
  String summaryHighlights(Object highlights) {
    return 'أبرز النقاط: $highlights';
  }

  @override
  String get encyclopediaTitle => 'الموسوعة';

  @override
  String get encyclopediaSubtitle => 'افهمي الكمية والمخاطر والتغيرات.';

  @override
  String get encyclopediaNote => 'ملاحظة صحية';

  @override
  String get encyclopediaHeroTitle => 'اجعلي كمية الدم واضحة';

  @override
  String get encyclopediaHeroBody =>
      'يمكن فهم كمية دم الحيض وتقديرها، فهي مؤشر صحي حقيقي.';

  @override
  String get copiedLink => 'تم نسخ الرابط';

  @override
  String get collapse => 'طيّ';

  @override
  String get expand => 'توسيع';

  @override
  String get keyPoints => 'النقاط الأساسية';

  @override
  String get redFlags => 'علامات تحذيرية';

  @override
  String get kbVitalTag => 'التتبع';

  @override
  String get kbVitalTitle => 'الحيض علامة حيوية';

  @override
  String get kbVitalLead =>
      'توقيت الدورة وكميتها ولونها والألم ونمط النزيف كلها تحمل إشارات.';

  @override
  String get kbVitalBody1 =>
      'تعاملي مع كل دورة كلقطة صحية شهرية لاكتشاف النزيف الغزير أو خطر فقر الدم أو الألم المستمر مبكرًا.';

  @override
  String get kbVitalBody2 =>
      'التسجيل المنتظم يحوّل الأعراض الغامضة إلى بيانات قابلة للمقارنة يمكنك مناقشتها مع الطبيب.';

  @override
  String get kbVitalBullet1 => 'تتبّعي التغيرات لترَيها بوضوح، دون قلق';

  @override
  String get kbVitalBullet2 => 'الأنماط أهم من يوم واحد غير معتاد';

  @override
  String get kbVitalBullet3 => 'الوصف الواضح يدعم قرارات أفضل';

  @override
  String get kbNormalTag => 'أساسيات';

  @override
  String get kbNormalTitle => 'اعرفي النطاق المعتاد لتلاحظي التغيرات';

  @override
  String get kbNormalLead => 'الدورة الشهرية أكثر من مجرد موعد قدومها.';

  @override
  String get kbNormalBody =>
      'راجعي التوقيت والمدة والكمية والجلطات واللون والألم معًا. التغيرات المفاجئة تستحق الانتباه.';

  @override
  String get kbNormalBullet1 =>
      'الدورات بين 21 و35 يومًا شائعة؛ والمهم هو نمطك الخاص';

  @override
  String get kbNormalBullet2 =>
      'يستمر الحيض غالبًا 3-7 أيام؛ النزيف لأكثر من 8 أيام يُعدّ مطوّلًا ويستدعي الانتباه';

  @override
  String get kbNormalBullet3 =>
      '20-80mL لكل دورة أمر شائع؛ والكمية الأكبر بكثير قد تشير إلى خطر';

  @override
  String get kbNormalBullet4 =>
      'الجلطات الكبيرة المتكررة أو التعب أو الدوخة أو التسرّب الليلي أمور تستحق التسجيل';

  @override
  String get kbRiskTag => 'المخاطر';

  @override
  String get kbRiskTitle => 'من السهل إغفال النزيف الغزير';

  @override
  String get kbRiskLead =>
      'غزارة الدم ليست علامة على صحة أفضل، ولا ينبغي تجاهلها.';

  @override
  String get kbRiskBody =>
      'انتبهي إذا احتجتِ إلى تغيير المنتجات كثيرًا، أو تأثر نومك أو عملك، أو ظهر التعب والدوخة.';

  @override
  String get kbRiskFlag1 => 'تشبّع فوطة أو سدادة كل ساعة لعدة ساعات متتالية';

  @override
  String get kbRiskFlag2 => 'تغيير المنتجات ليلًا أو استخدام أكثر من منتج معًا';

  @override
  String get kbRiskFlag3 => 'نزيف يتجاوز 7 أيام ويُربك الحياة اليومية';

  @override
  String get kbRiskFlag4 => 'تعب أو دوخة أو خفقان أو ضيق في التنفس';

  @override
  String get kbTrackTag => 'قائمة التحقق';

  @override
  String get kbTrackTitle => 'تتبّعي 6 جوانب مفيدة';

  @override
  String get kbTrackLead => 'مجموعة صغيرة ومنتظمة من السجلات تكفي.';

  @override
  String get kbTrackBody =>
      'تدعم هذه الجوانب تحليل الاتجاهات وتنبيهات المخاطر.';

  @override
  String get kbTrackBullet1 => 'تاريخ البدء وتاريخ الانتهاء والمدة';

  @override
  String get kbTrackBullet2 => 'الكمية اليومية أو عدد مرات تغيير المنتج';

  @override
  String get kbTrackBullet3 => 'اللون والجلطات';

  @override
  String get kbTrackBullet4 => 'شدة الألم واستخدام الأدوية';

  @override
  String get kbTrackBullet5 => 'النزيف خارج فترة الحيض';

  @override
  String get kbTrackBullet6 => 'تغيرات الطاقة والنوم';

  @override
  String get homeSubtitleActive => 'سجّلي يوميًا. تُحفظ المسودات تلقائيًا.';

  @override
  String get firstDayGuide =>
      'انتقلنا إلى آخر تاريخ بدء لديك. سجّلي هذا اليوم أولًا.';

  @override
  String get earliestDateReached => 'وصلتِ إلى أقدم تاريخ';

  @override
  String get todayReached => 'أنتِ بالفعل في اليوم الحالي';

  @override
  String deletedEvent(Object target) {
    return 'تم حذف $target';
  }

  @override
  String get undo => 'تراجع';

  @override
  String get editEvent => 'تعديل الحدث';

  @override
  String get padType => 'نوع الفوطة';

  @override
  String get tamponModel => 'طراز السدادة';

  @override
  String get clotType => 'نوع الجلطة';

  @override
  String get smallClot => 'جلطة صغيرة';

  @override
  String get largeClot => 'جلطة كبيرة';

  @override
  String get delete => 'حذف';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get recordSaved => 'تم حفظ السجل';

  @override
  String get recordSaveFailedDraftKept =>
      'تعذّر الإرسال. التغييرات محفوظة في مسودتك المحلية.';

  @override
  String get recentDays => 'آخر 14 يومًا';

  @override
  String get dateStripHint =>
      'المسي تاريخًا للتبديل. النقاط تُظهر اللون، والأرقام تُظهر الكمية.';

  @override
  String get previousDay => 'اليوم السابق';

  @override
  String get nextDay => 'اليوم التالي';

  @override
  String get today => 'اليوم';

  @override
  String get switching => 'جارٍ التبديل';

  @override
  String get todayLimit => 'وصلتِ إلى اليوم';

  @override
  String get markColorAndClots => 'تحديد اللون والجلطات';

  @override
  String get colorAndSymptoms => 'اللون والأعراض';

  @override
  String get addSmallClot => '+ جلطة صغيرة';

  @override
  String get addLargeClot => '+ جلطة كبيرة';

  @override
  String get recordedItems => 'العناصر المسجّلة';

  @override
  String get todayRecords => 'سجلات اليوم';

  @override
  String get noRecordsToday => 'لا توجد سجلات اليوم بعد.';

  @override
  String get saveRecord => 'حفظ السجل';

  @override
  String get synced => 'تمت المزامنة';

  @override
  String symptomEvent(Object name) {
    return 'عرَض · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'فوطة · $type · ${volume}mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'سدادة · $model · ${volume}mL';
  }

  @override
  String quotedEvent(Object name) {
    return '«$name»';
  }

  @override
  String get symptom => 'عرَض';

  @override
  String get padRecord => 'سجل الفوطة';

  @override
  String get tamponRecord => 'سجل السدادة';

  @override
  String get colorPink => 'وردي';

  @override
  String get colorRed => 'أحمر';

  @override
  String get colorRust => 'صدئي';

  @override
  String get colorDark => 'أحمر داكن';

  @override
  String get colorBrown => 'بني';

  @override
  String get draftPending => 'مسودة بانتظار الإرسال';

  @override
  String todayTotal(Object volume) {
    return 'إجمالي اليوم ${volume}mL';
  }

  @override
  String get realtimeVolumeHidden => 'الكمية اللحظية مخفية';

  @override
  String get clotEstimate => 'تقدير الجلطات';

  @override
  String get syncing => 'جارٍ المزامنة';

  @override
  String draftSavedAt(Object time) {
    return 'تم حفظ المسودة $time';
  }

  @override
  String syncedAt(Object time) {
    return 'تمت المزامنة $time';
  }

  @override
  String get cloudRecord => 'سجل سحابي';

  @override
  String get quickInput => 'إضافة سريعة';

  @override
  String get additionalInput => 'إضافة المزيد';

  @override
  String get precisionInputHint => 'اسحبي لاختيار قيمة دقيقة بوحدة mL.';

  @override
  String get quickInputHint => 'المسي قيمة جاهزة للإضافة السريعة.';

  @override
  String addVolume(Object volume) {
    return 'إضافة ${volume}mL';
  }

  @override
  String get tapToAdd => 'المسي للإضافة';

  @override
  String get reviewBeforeSubmit => 'راجعي قبل الإرسال';

  @override
  String get submitAndStart => 'إرسال وبدء التتبع';

  @override
  String completedProgress(Object current, Object total) {
    return 'تم إكمال $current/$total';
  }

  @override
  String get previousQuestion => 'السابق';

  @override
  String get skip => 'تخطٍّ';

  @override
  String get nextQuestion => 'التالي';

  @override
  String get submittingShort => 'جارٍ الإرسال';

  @override
  String get searchAndSelect => 'ابحثي واختاري';

  @override
  String get uncertain => 'لستُ متأكدة';

  @override
  String get uncertainOrForgot => 'لستُ متأكدة / لا أتذكر';

  @override
  String get preferNotToSay => 'أفضّل عدم الإجابة';

  @override
  String get selectDate => 'اختيار التاريخ';

  @override
  String get exactDate => 'تاريخ دقيق';

  @override
  String get yearMonthOnly => 'السنة والشهر فقط';

  @override
  String get year => 'السنة';

  @override
  String get month => 'الشهر';

  @override
  String get analysisSubtitleActive => 'راجعي المخاطر وتغيرات الدورة.';

  @override
  String loadFailedWithError(Object error) {
    return 'تعذّر التحميل: $error';
  }

  @override
  String get priorityRisks => 'مخاطر ذات أولوية';

  @override
  String get allCycles => 'جميع الدورات';

  @override
  String get cycles => 'الدورات';

  @override
  String get noCycles => 'لا توجد دورات متاحة للتحليل بعد.';

  @override
  String get moreCycles => 'المزيد من الدورات';

  @override
  String get riskLinkCopied => 'تم نسخ رابط المرجع';

  @override
  String get sharing => 'جارٍ المشاركة...';

  @override
  String get share => 'مشاركة';

  @override
  String get scoreUnit => 'نقطة';

  @override
  String get regularity => 'الانتظام';

  @override
  String get recentCycle => 'الدورة الأخيرة';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · $days أيام · ${volume}mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · فاصل $days يومًا';
  }

  @override
  String get sourceAcogVital => 'ACOG: الدورة الشهرية علامة حيوية';

  @override
  String get sourceMayoCycle => 'Mayo Clinic: أساسيات الدورة الشهرية';

  @override
  String get sourceCdcHeavy => 'CDC: نزيف الحيض الغزير';

  @override
  String get sourceNhsHeavy => 'NHS: الدورة الشهرية الغزيرة';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic: نزيف الحيض الغزير';

  @override
  String get sourceWhoEndometriosis => 'WHO: الانتباذ البطاني الرحمي';

  @override
  String get ritualRecordSavedTitle => 'تم التسجيل';

  @override
  String get ritualRecordSavedBody => 'بيانات جسمك لهذا اليوم محفوظة بأمان.';

  @override
  String get ritualFirstRecordTitle => 'سجلّك الأول';

  @override
  String get ritualFirstRecordBody =>
      'من هنا تبدأ بيانات جسمك. واصلي التسجيل، وستتضح الأنماط.';

  @override
  String get ritualOnboardingTitle => 'ملفك الصحي جاهز';

  @override
  String get ritualOnboardingBody =>
      'من الآن فصاعدًا، كل تسجيل يساعدك على فهم نفسك أكثر قليلًا.';

  @override
  String get suggestEntry => 'اقترحي فكرة';

  @override
  String get suggestBody =>
      'هل هناك ما لا يبدو مريحًا، أو ميزة تتمنين وجودها؟ يقرأ الفريق كل رسالة.';

  @override
  String get suggestHint => 'صِفي فكرتك أو المشكلة التي واجهتِها…';

  @override
  String get suggestSend => 'إرسال';

  @override
  String get suggestThanks => 'وصل اقتراحك إلى الفريق. نقرأ كل اقتراح.';

  @override
  String get suggestFailed => 'تعذّر الإرسال. يُرجى المحاولة مرة أخرى.';
}
