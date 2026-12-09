// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline => 'ورود با ایمیل، راه‌اندازی اولیه و ثبت روزانه.';

  @override
  String get connecting => 'در حال اتصال...';

  @override
  String get continueAction => 'ادامه';

  @override
  String get login => 'ورود';

  @override
  String get logout => 'خروج';

  @override
  String get email => 'ایمیل';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'ارسال کد';

  @override
  String get verificationCode => 'کد تأیید';

  @override
  String get verifyAndLogin => 'تأیید و ورود';

  @override
  String get resendCode => 'ارسال دوباره';

  @override
  String get verifyEmail => 'تأیید ایمیل';

  @override
  String get enterEmail => 'ایمیل را وارد کنید';

  @override
  String get editEmail => 'ویرایش';

  @override
  String get clearEmail => 'پاک کردن ایمیل';

  @override
  String get enterCode => 'کد تأیید را وارد کنید';

  @override
  String get codePlaceholder => 'کد 6 رقمی را وارد کنید';

  @override
  String get pasteCode => 'جای‌گذاری کد';

  @override
  String get resendAvailable => 'اکنون می‌توانید کد را دوباره ارسال کنید';

  @override
  String resendCountdown(int seconds) {
    return 'ارسال دوباره تا $seconds ثانیه دیگر';
  }

  @override
  String get devCode => 'کد تأیید محیط توسعه';

  @override
  String get codeCopied => 'کد تأیید کپی شد';

  @override
  String get copyCode => 'کپی کد';

  @override
  String get fillAndLogin => 'پر کردن و ورود';

  @override
  String get browseEncyclopedia => 'مرور دانشنامه';

  @override
  String get codeResent => 'کد تأیید جدید ارسال شد';

  @override
  String get clipboardCodeMissing => 'کلیپ‌بورد حاوی کد 6 رقمی نیست';

  @override
  String get emailCodeLogin => 'ورود با کد ایمیل';

  @override
  String get codeSentDescription => 'یک کد تأیید 6 رقمی به ایمیل شما ارسال شد.';

  @override
  String get verificationStep => 'تأیید';

  @override
  String get sendCodeFailed =>
      'ارسال کد تأیید ممکن نشد. لطفاً دوباره تلاش کنید.';

  @override
  String get invalidOrExpiredCode => 'کد تأیید نامعتبر است یا منقضی شده است.';

  @override
  String get loginFailed => 'ورود ممکن نشد. لطفاً دوباره تلاش کنید.';

  @override
  String get unexpectedError => 'مشکلی پیش آمد. لطفاً دوباره تلاش کنید.';

  @override
  String get codeSentHint => 'یک کد به این ایمیل ارسال شده است.';

  @override
  String get marketingHint => 'ما ایمیل تبلیغاتی ارسال نمی‌کنیم.';

  @override
  String get invalidEmail => 'یک نشانی ایمیل معتبر وارد کنید.';

  @override
  String get invalidCode => 'کد 6 رقمی را وارد کنید.';

  @override
  String get loadFailed => 'بارگیری ممکن نشد. لطفاً دوباره تلاش کنید.';

  @override
  String get homeTab => 'روزانه';

  @override
  String get analysisTab => 'تحلیل';

  @override
  String get encyclopediaTab => 'دانشنامه';

  @override
  String get settingsTab => 'تنظیمات';

  @override
  String get homeTitle => 'ثبت روزانه';

  @override
  String get homeSubtitle =>
      'چیدمان کارت‌های روشن و پس‌زمینهٔ ملایم اپ Taro را حفظ می‌کند.';

  @override
  String get openOnboarding => 'ادامهٔ راه‌اندازی اولیه';

  @override
  String get viewAnalysis => 'مشاهدهٔ تحلیل';

  @override
  String get todaySummary => 'امروز';

  @override
  String get signedInAs => 'وارد شده با';

  @override
  String get analysisTitle => 'تحلیل';

  @override
  String get analysisSubtitle =>
      'ثبت‌ها در قالب چرخه‌ها گروه‌بندی می‌شوند و روند و نشانه‌های خطر نمایش داده می‌شود.';

  @override
  String get startAnalysis => 'شروع تحلیل';

  @override
  String get healthScore => 'امتیاز سلامت';

  @override
  String get cycleCount => 'تعداد چرخه‌ها';

  @override
  String get trend => 'روند';

  @override
  String get settingsTitle => 'تنظیمات';

  @override
  String get settingsSubtitle => 'حساب، حریم خصوصی و ترجیحات ثبت.';

  @override
  String get signedInAccount => 'حساب واردشده';

  @override
  String get accountSection => 'حساب';

  @override
  String get privacyLanguageSection => 'حریم خصوصی و زبان';

  @override
  String get recordDisplaySection => 'نمایش ثبت‌ها';

  @override
  String get supportFeedbackSection => 'پشتیبانی و بازخورد';

  @override
  String get nickname => 'نام مستعار';

  @override
  String get nicknameSaved => 'نام مستعار ذخیره شد';

  @override
  String get saving => 'در حال ذخیره...';

  @override
  String get saveNickname => 'ذخیرهٔ نام مستعار';

  @override
  String get tamponHabit => 'از تامپون استفاده می‌کنم';

  @override
  String get tamponHabitHint =>
      'با حساب شما همگام می‌شود و تعیین می‌کند ثبت تامپون در صفحهٔ اصلی نمایش داده شود یا نه';

  @override
  String get showTamponRecords => 'نمایش ثبت تامپون';

  @override
  String get hideTamponRecords => 'پنهان کردن ثبت تامپون';

  @override
  String researchConsent(Object status) {
    return 'رضایت پژوهشی: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'وضعیت رضایت پژوهشی: $status';
  }

  @override
  String get consentAgreed => 'موافقت شده';

  @override
  String get consentDeclined => 'رد شده';

  @override
  String get consentNotSet => 'تعیین نشده';

  @override
  String get consentUnavailable => 'در دسترس نیست';

  @override
  String get editResearchConsent => 'ویرایش رضایت پژوهشی';

  @override
  String get savingPreferences => 'در حال ذخیرهٔ ترجیحات...';

  @override
  String get preferencesSaveFailed =>
      'ذخیره ممکن نشد. تنظیمات قبلی بازگردانده شد.';

  @override
  String get displaySettingsSaved => 'تنظیمات نمایش ذخیره شد';

  @override
  String get inputModeSaved => 'روش ورود داده ذخیره شد';

  @override
  String get showPadModule => 'نمایش بخش نوار بهداشتی';

  @override
  String get showPadModuleHint =>
      'فقط بر نمایش صفحهٔ اصلی اثر دارد، نه بر ثبت‌های ذخیره‌شده';

  @override
  String get showRealtimeBleeding => 'نمایش لحظه‌ای مقدار خونریزی';

  @override
  String get showRealtimeBleedingHint =>
      'فقط خلاصه را پنهان می‌کند و بر ثبت‌ها یا تحلیل اثری ندارد';

  @override
  String get inputMode => 'روش ورود داده';

  @override
  String get inputModeHint =>
      'حالت دقیق برای تعیین مقدار خونریزی از نوار لغزنده استفاده می‌کند. حالت سریع از دکمه‌های افزودن با یک لمس استفاده می‌کند.';

  @override
  String get padPrecisionMode => 'حالت دقیق نوار بهداشتی';

  @override
  String get tamponPrecisionMode => 'حالت دقیق تامپون';

  @override
  String get dragSliderInput => 'برای ثبت، نوار لغزنده را بکشید';

  @override
  String get quickButtonInput => 'برای افزودن سریع، دکمه‌ای را لمس کنید';

  @override
  String get padPrecisionPreview => 'پیش‌نمایش حالت دقیق نوار بهداشتی';

  @override
  String get tamponPrecisionPreview => 'پیش‌نمایش حالت دقیق تامپون';

  @override
  String get previewSpecifications => 'مشاهدهٔ اندازه‌ها و پیش‌نمایش مقدار';

  @override
  String get previewTamponHeight => 'مشاهدهٔ مدل و پیش‌نمایش ارتفاع اشباع';

  @override
  String get previewEnabledEffect => 'پیش‌نمایش حالت فعال';

  @override
  String get padPreviewTitle => 'نوار بهداشتی · پیش‌نمایش حالت دقیق';

  @override
  String get tamponPreviewTitle => 'تامپون · پیش‌نمایش حالت دقیق';

  @override
  String get precisionEnabledCaption =>
      'ورود دقیق فعال است. صفحهٔ اصلی از همان اندازه‌ها و نوار لغزنده استفاده می‌کند.';

  @override
  String get tamponPrecisionEnabledCaption =>
      'ورود دقیق فعال است. ارتفاع اشباع با مقدار خونریزی تغییر می‌کند.';

  @override
  String get quickModeCaption =>
      'حالت سریع فعال است. برای استفاده از نوار لغزنده در صفحهٔ اصلی، حالت دقیق را فعال کنید.';

  @override
  String get padUnit => 'mL / نوار';

  @override
  String get tamponUnit => 'mL / تامپون';

  @override
  String get padLiner => 'پد روزانه';

  @override
  String get padDay => 'روز';

  @override
  String get padNight => 'شب';

  @override
  String get padPants => 'شورت قاعدگی';

  @override
  String get tamponMini => 'مینی';

  @override
  String get tamponRegular => 'معمولی';

  @override
  String get tamponLarge => 'بزرگ';

  @override
  String get tamponSuper => 'سوپر';

  @override
  String get pad => 'نوار بهداشتی';

  @override
  String get tampon => 'تامپون';

  @override
  String bleedingVolume(Object volume) {
    return 'مقدار $volume';
  }

  @override
  String get volumeLow => 'کم';

  @override
  String get volumeMedium => 'متوسط';

  @override
  String get volumeHigh => 'زیاد';

  @override
  String get preview => 'پیش‌نمایش';

  @override
  String get done => 'تمام';

  @override
  String get submitFeedback => 'ارسال بازخورد';

  @override
  String get deleteAccount => 'حذف حساب';

  @override
  String get deleteAccountDescription =>
      'با حذف حساب، بلافاصله از حساب خارج می‌شوید. ثبت‌نام دوباره با همین ایمیل، حساب جدیدی می‌سازد و داده‌های فعلی را بازنمی‌گرداند.';

  @override
  String get confirmCurrentEmail =>
      'برای تأیید حذف، ایمیل فعلی خود را وارد کنید:';

  @override
  String get confirmEmail => 'تأیید ایمیل';

  @override
  String get deletingAccountState => 'در حال حذف حساب و پاک کردن نشست فعلی...';

  @override
  String get cancel => 'لغو';

  @override
  String get deleting => 'در حال حذف...';

  @override
  String get confirmDelete => 'تأیید حذف';

  @override
  String get confirmDeleteEmailError =>
      'برای تأیید حذف، ایمیلی را که اکنون با آن وارد شده‌اید وارد کنید';

  @override
  String get accountDeleted =>
      'حساب حذف شد. ثبت‌نام دوباره حساب جدیدی می‌سازد.';

  @override
  String get guestBanner =>
      'حالت مهمان: محتوای دانشنامه در دسترس است، اما ثبت و تحلیل نیاز به ورود دارد.';

  @override
  String get goToLogin => 'ورود';

  @override
  String get continueAfterLogin => 'ادامه پس از ورود';

  @override
  String get loginRequired => 'برای استفاده از این قابلیت وارد شوید.';

  @override
  String get loginBenefitDescription =>
      'وارد شوید تا ثبت‌های روزانه را ذخیره کنید، تحلیل‌ها را ببینید و داده‌ها را میان دستگاه‌ها همگام کنید.';

  @override
  String get loginBenefitRecords => 'ثبت‌های شما امن می‌ماند';

  @override
  String get loginBenefitAnalysis => 'تحلیل خودکار چرخه';

  @override
  String get loginBenefitSync => 'همگام‌سازی میان دستگاه‌ها';

  @override
  String get browseFirst => 'اول مرور کنم';

  @override
  String get language => 'زبان';

  @override
  String get languageSystem => 'زبان سیستم';

  @override
  String get languageZh => 'چینی';

  @override
  String get languageEn => 'انگلیسی';

  @override
  String get apiBaseUrl => 'نشانی پایهٔ API';

  @override
  String get copyTokenHint =>
      'کلاینت Flutter از احراز هویت با توکن Bearer استفاده می‌کند و به کوکی‌ها وابسته نیست.';

  @override
  String get loggedOut => 'از حساب خارج شدید';

  @override
  String get onboardingTitle => 'راه‌اندازی اولیه';

  @override
  String get onboardingSubtitle =>
      'مخزن کد از قبل APIهای کامل راه‌اندازی اولیه را دارد. Flutter ابتدا یک صفحهٔ موقت نگه می‌دارد و سپس می‌تواند روند Taro را دنبال کند.';

  @override
  String get goToHome => 'رفتن به صفحهٔ اصلی';

  @override
  String get unknown => 'تعیین نشده';

  @override
  String get authenticated => 'وارد شده';

  @override
  String get notAuthenticated => 'خارج شده';

  @override
  String get useTampon => 'فعال کردن بخش تامپون';

  @override
  String get refresh => 'تازه‌سازی';

  @override
  String get loading => 'در حال بارگیری...';

  @override
  String get retry => 'تلاش دوباره';

  @override
  String get guestGateTitle => 'ورود لازم است';

  @override
  String get guestGateDescription =>
      'محتوای دانشنامه عمومی است. ثبت، تحلیل و تنظیمات نیاز به ورود دارند.';

  @override
  String get backToEncyclopedia => 'بازگشت به دانشنامه';

  @override
  String get feedbackTitle => 'بازخورد';

  @override
  String get feedbackType => 'نوع مشکل';

  @override
  String get feedbackBug => 'اشکال';

  @override
  String get feedbackExperience => 'تجربهٔ کاربری';

  @override
  String get feedbackFeature => 'درخواست قابلیت';

  @override
  String get feedbackContent => 'محتوا';

  @override
  String get feedbackOther => 'سایر';

  @override
  String get feedbackSubmitted => 'ارسال شد';

  @override
  String get feedbackDraftRestored => 'پیش‌نویس قبلی بازیابی شد';

  @override
  String get feedbackDraftHint => 'پیش‌نویس به‌طور خودکار ذخیره می‌شود';

  @override
  String feedbackDraftSaved(Object time) {
    return 'پیش‌نویس ذخیره شد $time';
  }

  @override
  String get feedbackDescription => 'توضیحات';

  @override
  String get feedbackDescriptionHint =>
      'شرح دهید چه کردید، چه انتظاری داشتید و چه دیدید';

  @override
  String get feedbackSpecificHint => 'جزئیات دقیق به بررسی ما کمک می‌کند';

  @override
  String get feedbackMinimumHint => 'دست‌کم 5 نویسه وارد کنید';

  @override
  String get feedbackContact => 'راه تماس (اختیاری)';

  @override
  String get feedbackContactHint => 'ایمیل / WeChat / تلفن';

  @override
  String get submitting => 'در حال ارسال...';

  @override
  String get cycleDetail => 'جزئیات چرخه';

  @override
  String get cycleShareCopied => 'مسیر اشتراک‌گذاری چرخه کپی شد';

  @override
  String get cycleSummaryCopied => 'خلاصهٔ چرخه کپی شد';

  @override
  String get copyCycleSummary => 'کپی خلاصهٔ چرخه';

  @override
  String get explanationLinkCopied => 'پیوند توضیح کپی شد';

  @override
  String get dailyDetails => 'جزئیات روزانه';

  @override
  String get noBleedingDays => 'برای این چرخه روز خونریزی ثبت نشده است.';

  @override
  String get productSettlement => 'خلاصهٔ محصولات';

  @override
  String get cycleLoadFailed => 'بارگیری جزئیات چرخه ممکن نشد';

  @override
  String daysAndVolume(Object days, Object volume) {
    return '$days روز · ${volume}mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'رنگ $color · لخته $clot · علائم $symptoms';
  }

  @override
  String get notRecorded => 'ثبت نشده';

  @override
  String get level => 'سطح';

  @override
  String get distribution => 'توزیع';

  @override
  String get color => 'رنگ';

  @override
  String get clot => 'لخته';

  @override
  String get distributionAbnormal => 'توزیع نیازمند توجه';

  @override
  String get colorAbnormal => 'رنگ نیازمند توجه';

  @override
  String get clotAbnormal => 'لخته نیازمند توجه';

  @override
  String get trendStable => 'روند کلی پایدار است';

  @override
  String summaryHighlights(Object highlights) {
    return 'نکات برجسته: $highlights';
  }

  @override
  String get encyclopediaTitle => 'دانشنامه';

  @override
  String get encyclopediaSubtitle =>
      'مقدار خونریزی، خطرها و تغییرات را بشناسید.';

  @override
  String get encyclopediaNote => 'نکتهٔ سلامت';

  @override
  String get encyclopediaHeroTitle => 'مقدار خون قاعدگی را روشن کنید';

  @override
  String get encyclopediaHeroBody =>
      'مقدار خونریزی را می‌توان فهمید و تخمین زد. این یک نشانهٔ واقعی سلامت است.';

  @override
  String get copiedLink => 'پیوند کپی شد';

  @override
  String get collapse => 'بستن';

  @override
  String get expand => 'باز کردن';

  @override
  String get keyPoints => 'نکات کلیدی';

  @override
  String get redFlags => 'علائم هشدار';

  @override
  String get kbVitalTag => 'ثبت';

  @override
  String get kbVitalTitle => 'قاعدگی یک علامت حیاتی است';

  @override
  String get kbVitalLead =>
      'زمان چرخه، مقدار، رنگ، درد و الگوی خونریزی همگی پیام‌هایی دارند.';

  @override
  String get kbVitalBody1 =>
      'هر دورهٔ قاعدگی را یک تصویر ماهانه از سلامت خود بدانید تا خونریزی شدید، خطر کم‌خونی یا درد مداوم را زودتر تشخیص دهید.';

  @override
  String get kbVitalBody2 =>
      'ثبت منظم، علائم مبهم را به داده‌هایی قابل مقایسه تبدیل می‌کند که می‌توانید با پزشک در میان بگذارید.';

  @override
  String get kbVitalBullet1 =>
      'تغییرات را ثبت کنید تا آن‌ها را روشن ببینید، بی‌دغدغه';

  @override
  String get kbVitalBullet2 => 'الگوها مهم‌تر از یک روز غیرعادی‌اند';

  @override
  String get kbVitalBullet3 => 'توصیف روشن به تصمیم‌گیری بهتر کمک می‌کند';

  @override
  String get kbNormalTag => 'مبانی';

  @override
  String get kbNormalTitle => 'محدودهٔ معمول را بشناسید تا تغییرات را ببینید';

  @override
  String get kbNormalLead => 'قاعدگی فقط آمدن یا نیامدن نیست.';

  @override
  String get kbNormalBody =>
      'زمان، مدت، مقدار، لخته، رنگ و درد را با هم بررسی کنید. تغییرات ناگهانی شایستهٔ توجه‌اند.';

  @override
  String get kbNormalBullet1 =>
      'چرخه‌های 21 تا 35 روزه رایج‌اند؛ الگوی خود شما مهم است';

  @override
  String get kbNormalBullet2 =>
      'قاعدگی معمولاً 3-7 روز طول می‌کشد؛ خونریزی بیش از 8 روز طولانی به شمار می‌آید و نیازمند توجه است';

  @override
  String get kbNormalBullet3 =>
      '20-80mL در هر چرخه رایج است؛ مقدار بسیار بیشتر ممکن است نشانهٔ خطر باشد';

  @override
  String get kbNormalBullet4 =>
      'لخته‌های بزرگ مکرر، خستگی، سرگیجه یا نشت شبانه ارزش ثبت دارند';

  @override
  String get kbRiskTag => 'خطر';

  @override
  String get kbRiskTitle => 'خونریزی شدید به‌آسانی نادیده گرفته می‌شود';

  @override
  String get kbRiskLead =>
      'خونریزی زیاد نشانهٔ سلامت بیشتر نیست و نباید نادیده گرفته شود.';

  @override
  String get kbRiskBody =>
      'اگر مجبورید محصول را مکرر تعویض کنید، خواب یا کارتان مختل می‌شود، یا دچار خستگی و سرگیجه می‌شوید، توجه کنید.';

  @override
  String get kbRiskFlag1 =>
      'خیس شدن کامل یک نوار یا تامپون در هر ساعت، چند ساعت پشت سر هم';

  @override
  String get kbRiskFlag2 =>
      'تعویض محصول در طول شب یا استفادهٔ هم‌زمان از چند محصول';

  @override
  String get kbRiskFlag3 =>
      'خونریزی بیش از 7 روز که زندگی روزمره را مختل می‌کند';

  @override
  String get kbRiskFlag4 => 'خستگی، سرگیجه، تپش قلب یا تنگی نفس';

  @override
  String get kbTrackTag => 'چک‌لیست';

  @override
  String get kbTrackTitle => '6 جنبهٔ مفید را ثبت کنید';

  @override
  String get kbTrackLead => 'مجموعه‌ای کوچک و منظم از ثبت‌ها کافی است.';

  @override
  String get kbTrackBody =>
      'این جنبه‌ها پشتیبان تحلیل روند و هشدارهای خطر هستند.';

  @override
  String get kbTrackBullet1 => 'تاریخ شروع، تاریخ پایان و مدت';

  @override
  String get kbTrackBullet2 => 'مقدار روزانه یا دفعات تعویض محصول';

  @override
  String get kbTrackBullet3 => 'رنگ و لخته';

  @override
  String get kbTrackBullet4 => 'شدت درد و مصرف دارو';

  @override
  String get kbTrackBullet5 => 'خونریزی خارج از دورهٔ قاعدگی';

  @override
  String get kbTrackBullet6 => 'تغییرات انرژی و خواب';

  @override
  String get homeSubtitleActive =>
      'هر روز ثبت کنید. پیش‌نویس‌ها خودکار ذخیره می‌شوند.';

  @override
  String get firstDayGuide =>
      'به آخرین تاریخ شروع شما رفتیم. ابتدا این روز را ثبت کنید.';

  @override
  String get earliestDateReached => 'به قدیمی‌ترین تاریخ رسیدید';

  @override
  String get todayReached => 'هم‌اکنون در امروز هستید';

  @override
  String deletedEvent(Object target) {
    return '$target حذف شد';
  }

  @override
  String get undo => 'واگرد';

  @override
  String get editEvent => 'ویرایش رویداد';

  @override
  String get padType => 'نوع نوار';

  @override
  String get tamponModel => 'مدل تامپون';

  @override
  String get clotType => 'نوع لخته';

  @override
  String get smallClot => 'لختهٔ کوچک';

  @override
  String get largeClot => 'لختهٔ بزرگ';

  @override
  String get delete => 'حذف';

  @override
  String get saveChanges => 'ذخیرهٔ تغییرات';

  @override
  String get recordSaved => 'ثبت ذخیره شد';

  @override
  String get recordSaveFailedDraftKept =>
      'ارسال ممکن نشد. تغییرات در پیش‌نویس محلی شما باقی می‌ماند.';

  @override
  String get recentDays => '14 روز اخیر';

  @override
  String get dateStripHint =>
      'برای جابه‌جایی، تاریخی را لمس کنید. نقطه‌ها رنگ و اعداد مقدار را نشان می‌دهند.';

  @override
  String get previousDay => 'روز قبل';

  @override
  String get nextDay => 'روز بعد';

  @override
  String get today => 'امروز';

  @override
  String get switching => 'در حال جابه‌جایی';

  @override
  String get todayLimit => 'به امروز رسیدید';

  @override
  String get markColorAndClots => 'علامت‌گذاری رنگ و لخته';

  @override
  String get colorAndSymptoms => 'رنگ و علائم';

  @override
  String get addSmallClot => '+ لختهٔ کوچک';

  @override
  String get addLargeClot => '+ لختهٔ بزرگ';

  @override
  String get recordedItems => 'موارد ثبت‌شده';

  @override
  String get todayRecords => 'ثبت‌های امروز';

  @override
  String get noRecordsToday => 'هنوز ثبتی برای امروز وجود ندارد.';

  @override
  String get saveRecord => 'ذخیرهٔ ثبت';

  @override
  String get synced => 'همگام شد';

  @override
  String symptomEvent(Object name) {
    return 'علامت · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'نوار · $type · ${volume}mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'تامپون · $model · ${volume}mL';
  }

  @override
  String quotedEvent(Object name) {
    return '«$name»';
  }

  @override
  String get symptom => 'علامت';

  @override
  String get padRecord => 'ثبت نوار';

  @override
  String get tamponRecord => 'ثبت تامپون';

  @override
  String get colorPink => 'صورتی';

  @override
  String get colorRed => 'قرمز';

  @override
  String get colorRust => 'زنگاری';

  @override
  String get colorDark => 'قرمز تیره';

  @override
  String get colorBrown => 'قهوه‌ای';

  @override
  String get draftPending => 'پیش‌نویس در انتظار';

  @override
  String todayTotal(Object volume) {
    return 'مجموع امروز ${volume}mL';
  }

  @override
  String get realtimeVolumeHidden => 'مقدار لحظه‌ای پنهان است';

  @override
  String get clotEstimate => 'برآورد لخته';

  @override
  String get syncing => 'در حال همگام‌سازی';

  @override
  String draftSavedAt(Object time) {
    return 'پیش‌نویس ذخیره شد $time';
  }

  @override
  String syncedAt(Object time) {
    return 'همگام شد $time';
  }

  @override
  String get cloudRecord => 'ثبت ابری';

  @override
  String get quickInput => 'افزودن سریع';

  @override
  String get additionalInput => 'افزودن بیشتر';

  @override
  String get precisionInputHint => 'بکشید تا مقدار دقیق را به mL انتخاب کنید.';

  @override
  String get quickInputHint => 'برای افزودن سریع، یک مقدار آماده را لمس کنید.';

  @override
  String addVolume(Object volume) {
    return 'افزودن ${volume}mL';
  }

  @override
  String get tapToAdd => 'برای افزودن لمس کنید';

  @override
  String get reviewBeforeSubmit => 'بازبینی پیش از ارسال';

  @override
  String get submitAndStart => 'ارسال و شروع ثبت';

  @override
  String completedProgress(Object current, Object total) {
    return 'تکمیل‌شده $current/$total';
  }

  @override
  String get previousQuestion => 'قبلی';

  @override
  String get skip => 'رد شدن';

  @override
  String get nextQuestion => 'بعدی';

  @override
  String get submittingShort => 'در حال ارسال';

  @override
  String get searchAndSelect => 'جست‌وجو و انتخاب';

  @override
  String get uncertain => 'مطمئن نیستم';

  @override
  String get uncertainOrForgot => 'مطمئن نیستم / به یاد ندارم';

  @override
  String get preferNotToSay => 'ترجیح می‌دهم نگویم';

  @override
  String get selectDate => 'انتخاب تاریخ';

  @override
  String get exactDate => 'تاریخ دقیق';

  @override
  String get yearMonthOnly => 'فقط سال و ماه';

  @override
  String get year => 'سال';

  @override
  String get month => 'ماه';

  @override
  String get analysisSubtitleActive => 'خطرها و تغییرات چرخه را مرور کنید.';

  @override
  String loadFailedWithError(Object error) {
    return 'بارگیری ممکن نشد: $error';
  }

  @override
  String get priorityRisks => 'خطرهای دارای اولویت';

  @override
  String get allCycles => 'همهٔ چرخه‌ها';

  @override
  String get cycles => 'چرخه‌ها';

  @override
  String get noCycles => 'هنوز چرخه‌ای برای تحلیل وجود ندارد.';

  @override
  String get moreCycles => 'چرخه‌های بیشتر';

  @override
  String get riskLinkCopied => 'پیوند منبع کپی شد';

  @override
  String get sharing => 'در حال اشتراک‌گذاری...';

  @override
  String get share => 'اشتراک‌گذاری';

  @override
  String get scoreUnit => 'امتیاز';

  @override
  String get regularity => 'نظم';

  @override
  String get recentCycle => 'چرخهٔ اخیر';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · $days روز · ${volume}mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · فاصلهٔ $days روزه';
  }

  @override
  String get sourceAcogVital => 'ACOG: چرخهٔ قاعدگی به‌عنوان علامت حیاتی';

  @override
  String get sourceMayoCycle => 'Mayo Clinic: مبانی چرخهٔ قاعدگی';

  @override
  String get sourceCdcHeavy => 'CDC: خونریزی شدید قاعدگی';

  @override
  String get sourceNhsHeavy => 'NHS: قاعدگی‌های پرخون';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic: خونریزی شدید قاعدگی';

  @override
  String get sourceWhoEndometriosis => 'WHO: اندومتریوز';

  @override
  String get ritualRecordSavedTitle => 'ثبت شد';

  @override
  String get ritualRecordSavedBody =>
      'داده‌های امروز بدن شما با امنیت ذخیره شد.';

  @override
  String get ritualFirstRecordTitle => 'نخستین ثبت شما';

  @override
  String get ritualFirstRecordBody =>
      'داده‌های بدن شما از اینجا آغاز می‌شود. ادامه دهید تا الگوها نمایان شوند.';

  @override
  String get ritualOnboardingTitle => 'نمایهٔ بدن شما آماده است';

  @override
  String get ritualOnboardingBody =>
      'از این پس، هر ثبت کمک می‌کند خودتان را کمی بهتر بشناسید.';

  @override
  String get suggestEntry => 'پیشنهاد یک ایده';

  @override
  String get suggestBody =>
      'چیزی درست به نظر نمی‌رسد یا قابلیتی را دوست دارید داشته باشیم؟ تیم همهٔ پیام‌ها را می‌خواند.';

  @override
  String get suggestHint => 'ایده یا مشکلی را که با آن روبه‌رو شدید بنویسید…';

  @override
  String get suggestSend => 'ارسال';

  @override
  String get suggestThanks =>
      'پیشنهاد شما به تیم رسید. همهٔ پیشنهادها را می‌خوانیم.';

  @override
  String get suggestFailed => 'ارسال نشد. لطفاً دوباره تلاش کنید.';
}
