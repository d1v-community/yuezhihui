// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline => 'כניסה עם אימייל, הגדרה ראשונית ומעקב יומי.';

  @override
  String get connecting => 'מתחבר...';

  @override
  String get continueAction => 'המשך';

  @override
  String get login => 'כניסה';

  @override
  String get logout => 'יציאה';

  @override
  String get email => 'אימייל';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'שליחת קוד';

  @override
  String get verificationCode => 'קוד אימות';

  @override
  String get verifyAndLogin => 'אימות וכניסה';

  @override
  String get resendCode => 'שליחה חוזרת';

  @override
  String get verifyEmail => 'אימות אימייל';

  @override
  String get enterEmail => 'הזיני אימייל';

  @override
  String get editEmail => 'עריכה';

  @override
  String get clearEmail => 'ניקוי אימייל';

  @override
  String get enterCode => 'הזיני קוד אימות';

  @override
  String get codePlaceholder => 'הזיני את הקוד בן 6 הספרות';

  @override
  String get pasteCode => 'הדבקת קוד';

  @override
  String get resendAvailable => 'אפשר לשלוח את הקוד שוב';

  @override
  String resendCountdown(int seconds) {
    return 'שליחה חוזרת בעוד $seconds שנ׳';
  }

  @override
  String get devCode => 'קוד אימות לסביבת פיתוח';

  @override
  String get codeCopied => 'קוד האימות הועתק';

  @override
  String get copyCode => 'העתקת קוד';

  @override
  String get fillAndLogin => 'מילוי וכניסה';

  @override
  String get browseEncyclopedia => 'עיון באנציקלופדיה';

  @override
  String get codeResent => 'נשלח קוד אימות חדש';

  @override
  String get clipboardCodeMissing => 'הלוח אינו מכיל קוד בן 6 ספרות';

  @override
  String get emailCodeLogin => 'כניסה עם קוד באימייל';

  @override
  String get codeSentDescription => 'קוד אימות בן 6 ספרות נשלח לאימייל שלך.';

  @override
  String get verificationStep => 'אימות';

  @override
  String get sendCodeFailed => 'לא ניתן לשלוח את קוד האימות. נסי שוב.';

  @override
  String get invalidOrExpiredCode => 'קוד האימות שגוי או שפג תוקפו.';

  @override
  String get loginFailed => 'לא ניתן להיכנס. נסי שוב.';

  @override
  String get unexpectedError => 'משהו השתבש. נסי שוב.';

  @override
  String get codeSentHint => 'נשלח קוד לאימייל הזה.';

  @override
  String get marketingHint => 'איננו שולחים אימיילים שיווקיים.';

  @override
  String get invalidEmail => 'הזיני כתובת אימייל תקינה.';

  @override
  String get invalidCode => 'הזיני את הקוד בן 6 הספרות.';

  @override
  String get loadFailed => 'לא ניתן לטעון. נסי שוב.';

  @override
  String get homeTab => 'יומי';

  @override
  String get analysisTab => 'ניתוח';

  @override
  String get encyclopediaTab => 'אנציקלופדיה';

  @override
  String get settingsTab => 'הגדרות';

  @override
  String get homeTitle => 'מעקב יומי';

  @override
  String get homeSubtitle =>
      'שומר על פריסת הכרטיסים הבהירה והרקע הרך מאפליקציית Taro.';

  @override
  String get openOnboarding => 'המשך ההגדרה הראשונית';

  @override
  String get viewAnalysis => 'הצגת הניתוח';

  @override
  String get todaySummary => 'היום';

  @override
  String get signedInAs => 'מחוברת בתור';

  @override
  String get analysisTitle => 'ניתוח';

  @override
  String get analysisSubtitle =>
      'הרישומים מקובצים למחזורים עם רמזים למגמות ולסיכונים.';

  @override
  String get startAnalysis => 'התחלת ניתוח';

  @override
  String get healthScore => 'ציון בריאות';

  @override
  String get cycleCount => 'מספר מחזורים';

  @override
  String get trend => 'מגמה';

  @override
  String get settingsTitle => 'הגדרות';

  @override
  String get settingsSubtitle => 'חשבון, פרטיות והעדפות מעקב.';

  @override
  String get signedInAccount => 'החשבון המחובר';

  @override
  String get accountSection => 'חשבון';

  @override
  String get privacyLanguageSection => 'פרטיות ושפה';

  @override
  String get recordDisplaySection => 'תצוגת המעקב';

  @override
  String get supportFeedbackSection => 'תמיכה ומשוב';

  @override
  String get nickname => 'כינוי';

  @override
  String get nicknameSaved => 'הכינוי נשמר';

  @override
  String get saving => 'שומר...';

  @override
  String get saveNickname => 'שמירת כינוי';

  @override
  String get tamponHabit => 'אני משתמשת בטמפונים';

  @override
  String get tamponHabitHint =>
      'מסונכרן עם החשבון שלך וקובע אם מעקב הטמפונים יופיע בדף הבית';

  @override
  String get showTamponRecords => 'הצגת מעקב טמפונים';

  @override
  String get hideTamponRecords => 'הסתרת מעקב טמפונים';

  @override
  String researchConsent(Object status) {
    return 'הסכמה למחקר: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'סטטוס הסכמה למחקר: $status';
  }

  @override
  String get consentAgreed => 'הסכמתי';

  @override
  String get consentDeclined => 'סירבתי';

  @override
  String get consentNotSet => 'לא הוגדר';

  @override
  String get consentUnavailable => 'לא זמין';

  @override
  String get editResearchConsent => 'עריכת ההסכמה למחקר';

  @override
  String get savingPreferences => 'שומר העדפות...';

  @override
  String get preferencesSaveFailed => 'לא ניתן לשמור. ההגדרות הקודמות שוחזרו.';

  @override
  String get displaySettingsSaved => 'הגדרות התצוגה נשמרו';

  @override
  String get inputModeSaved => 'שיטת ההזנה נשמרה';

  @override
  String get showPadModule => 'הצגת מודול התחבושות';

  @override
  String get showPadModuleHint =>
      'משפיע רק על תצוגת דף הבית, לא על הרישומים השמורים';

  @override
  String get showRealtimeBleeding => 'הצגת כמות הדימום בזמן אמת';

  @override
  String get showRealtimeBleedingHint =>
      'מסתיר את הסיכום בלבד, בלי להשפיע על הרישומים או על הניתוח';

  @override
  String get inputMode => 'שיטת הזנה';

  @override
  String get inputModeHint =>
      'מצב מדויק משתמש במחוון לקביעת כמות הדימום. מצב מהיר משתמש בכפתורי הוספה בהקשה.';

  @override
  String get padPrecisionMode => 'מצב מדויק לתחבושות';

  @override
  String get tamponPrecisionMode => 'מצב מדויק לטמפונים';

  @override
  String get dragSliderInput => 'גררי את המחוון כדי לרשום';

  @override
  String get quickButtonInput => 'הקישי על כפתור להוספה מהירה';

  @override
  String get padPrecisionPreview => 'תצוגה מקדימה של מצב מדויק לתחבושות';

  @override
  String get tamponPrecisionPreview => 'תצוגה מקדימה של מצב מדויק לטמפונים';

  @override
  String get previewSpecifications => 'הצגת מידות ותצוגה מקדימה של הכמות';

  @override
  String get previewTamponHeight => 'הצגת דגם ותצוגה מקדימה של גובה הספיגה';

  @override
  String get previewEnabledEffect => 'תצוגה מקדימה של המצב הפעיל';

  @override
  String get padPreviewTitle => 'תחבושת · תצוגה מקדימה של מצב מדויק';

  @override
  String get tamponPreviewTitle => 'טמפון · תצוגה מקדימה של מצב מדויק';

  @override
  String get precisionEnabledCaption =>
      'ההזנה המדויקת פעילה. דף הבית משתמש באותן מידות ובאותו מחוון.';

  @override
  String get tamponPrecisionEnabledCaption =>
      'ההזנה המדויקת פעילה. גובה הספיגה משתנה בהתאם לכמות הדימום.';

  @override
  String get quickModeCaption =>
      'המצב המהיר פעיל. הפעילי את המצב המדויק כדי להשתמש במחוון בדף הבית.';

  @override
  String get padUnit => 'mL / תחבושת';

  @override
  String get tamponUnit => 'mL / טמפון';

  @override
  String get padLiner => 'מגן תחתון';

  @override
  String get padDay => 'יום';

  @override
  String get padNight => 'לילה';

  @override
  String get padPants => 'תחתוני מחזור';

  @override
  String get tamponMini => 'מיני';

  @override
  String get tamponRegular => 'רגיל';

  @override
  String get tamponLarge => 'גדול';

  @override
  String get tamponSuper => 'סופר';

  @override
  String get pad => 'תחבושת היגיינית';

  @override
  String get tampon => 'טמפון';

  @override
  String bleedingVolume(Object volume) {
    return 'כמות $volume';
  }

  @override
  String get volumeLow => 'נמוכה';

  @override
  String get volumeMedium => 'בינונית';

  @override
  String get volumeHigh => 'גבוהה';

  @override
  String get preview => 'תצוגה מקדימה';

  @override
  String get done => 'סיום';

  @override
  String get submitFeedback => 'שליחת משוב';

  @override
  String get deleteAccount => 'מחיקת חשבון';

  @override
  String get deleteAccountDescription =>
      'מחיקת החשבון מנתקת אותך מיד. הרשמה מחדש עם אותו אימייל יוצרת חשבון חדש ואינה משחזרת את הנתונים הנוכחיים.';

  @override
  String get confirmCurrentEmail =>
      'הזיני את האימייל הנוכחי שלך כדי לאשר את המחיקה:';

  @override
  String get confirmEmail => 'אישור אימייל';

  @override
  String get deletingAccountState =>
      'מוחק את החשבון ומנקה את ההתחברות הנוכחית...';

  @override
  String get cancel => 'ביטול';

  @override
  String get deleting => 'מוחק...';

  @override
  String get confirmDelete => 'אישור מחיקה';

  @override
  String get confirmDeleteEmailError =>
      'הזיני את האימייל המחובר כעת כדי לאשר את המחיקה';

  @override
  String get accountDeleted => 'החשבון נמחק. הרשמה מחדש תיצור חשבון חדש.';

  @override
  String get guestBanner =>
      'מצב אורחת: תוכן האנציקלופדיה זמין, אבל מעקב וניתוח דורשים כניסה.';

  @override
  String get goToLogin => 'כניסה';

  @override
  String get continueAfterLogin => 'המשך אחרי הכניסה';

  @override
  String get loginRequired => 'יש להיכנס כדי להשתמש בתכונה הזו.';

  @override
  String get loginBenefitDescription =>
      'היכנסי כדי לשמור רישומים יומיים, לצפות בניתוח ולסנכרן נתונים בין מכשירים.';

  @override
  String get loginBenefitRecords => 'הרישומים שלך שמורים בבטחה';

  @override
  String get loginBenefitAnalysis => 'ניתוח מחזור אוטומטי';

  @override
  String get loginBenefitSync => 'סנכרון בין מכשירים';

  @override
  String get browseFirst => 'קודם לעיין';

  @override
  String get language => 'שפה';

  @override
  String get languageSystem => 'שפת המערכת';

  @override
  String get languageZh => 'סינית';

  @override
  String get languageEn => 'אנגלית';

  @override
  String get apiBaseUrl => 'כתובת בסיס של API';

  @override
  String get copyTokenHint =>
      'לקוח Flutter משתמש באימות Bearer token ואינו תלוי בעוגיות.';

  @override
  String get loggedOut => 'יצאת מהחשבון';

  @override
  String get onboardingTitle => 'הגדרה ראשונית';

  @override
  String get onboardingSubtitle =>
      'במאגר כבר קיימים ממשקי API מלאים להגדרה הראשונית. Flutter שומר תחילה דף זמני, ולאחר מכן יכול לעקוב אחר התהליך של Taro.';

  @override
  String get goToHome => 'מעבר לדף הבית';

  @override
  String get unknown => 'לא הוגדר';

  @override
  String get authenticated => 'מחוברת';

  @override
  String get notAuthenticated => 'לא מחוברת';

  @override
  String get useTampon => 'הפעלת מודול הטמפונים';

  @override
  String get refresh => 'רענון';

  @override
  String get loading => 'טוען...';

  @override
  String get retry => 'ניסיון חוזר';

  @override
  String get guestGateTitle => 'נדרשת כניסה';

  @override
  String get guestGateDescription =>
      'תוכן האנציקלופדיה פתוח לכולן. מעקב, ניתוח והגדרות דורשים כניסה.';

  @override
  String get backToEncyclopedia => 'חזרה לאנציקלופדיה';

  @override
  String get feedbackTitle => 'משוב';

  @override
  String get feedbackType => 'סוג הבעיה';

  @override
  String get feedbackBug => 'באג';

  @override
  String get feedbackExperience => 'שימושיות';

  @override
  String get feedbackFeature => 'בקשת תכונה';

  @override
  String get feedbackContent => 'תוכן';

  @override
  String get feedbackOther => 'אחר';

  @override
  String get feedbackSubmitted => 'נשלח';

  @override
  String get feedbackDraftRestored => 'הטיוטה הקודמת שוחזרה';

  @override
  String get feedbackDraftHint => 'הטיוטה נשמרת אוטומטית';

  @override
  String feedbackDraftSaved(Object time) {
    return 'הטיוטה נשמרה $time';
  }

  @override
  String get feedbackDescription => 'תיאור';

  @override
  String get feedbackDescriptionHint => 'תארי מה עשית, למה ציפית ומה ראית';

  @override
  String get feedbackSpecificHint => 'פרטים ספציפיים עוזרים לנו לבדוק';

  @override
  String get feedbackMinimumHint => 'הזיני לפחות 5 תווים';

  @override
  String get feedbackContact => 'פרטי קשר (רשות)';

  @override
  String get feedbackContactHint => 'אימייל / WeChat / טלפון';

  @override
  String get submitting => 'שולח...';

  @override
  String get cycleDetail => 'פרטי המחזור';

  @override
  String get cycleShareCopied => 'נתיב השיתוף של המחזור הועתק';

  @override
  String get cycleSummaryCopied => 'סיכום המחזור הועתק';

  @override
  String get copyCycleSummary => 'העתקת סיכום המחזור';

  @override
  String get explanationLinkCopied => 'קישור ההסבר הועתק';

  @override
  String get dailyDetails => 'פירוט יומי';

  @override
  String get noBleedingDays => 'לא נרשמו ימי דימום במחזור הזה.';

  @override
  String get productSettlement => 'סיכום מוצרים';

  @override
  String get cycleLoadFailed => 'לא ניתן לטעון את פרטי המחזור';

  @override
  String daysAndVolume(Object days, Object volume) {
    return '$days ימים · ${volume}mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'צבע $color · קרישים $clot · תסמינים $symptoms';
  }

  @override
  String get notRecorded => 'לא נרשם';

  @override
  String get level => 'רמה';

  @override
  String get distribution => 'פיזור';

  @override
  String get color => 'צבע';

  @override
  String get clot => 'קרישים';

  @override
  String get distributionAbnormal => 'פיזור שדורש תשומת לב';

  @override
  String get colorAbnormal => 'צבע שדורש תשומת לב';

  @override
  String get clotAbnormal => 'קרישים שדורשים תשומת לב';

  @override
  String get trendStable => 'המגמה הכללית יציבה';

  @override
  String summaryHighlights(Object highlights) {
    return 'עיקרי הדברים: $highlights';
  }

  @override
  String get encyclopediaTitle => 'אנציקלופדיה';

  @override
  String get encyclopediaSubtitle => 'להבין כמות, סיכונים ושינויים.';

  @override
  String get encyclopediaNote => 'הערת בריאות';

  @override
  String get encyclopediaHeroTitle => 'להבין את כמות הדימום';

  @override
  String get encyclopediaHeroBody =>
      'את כמות הדימום אפשר להבין ולהעריך. זהו מדד בריאותי אמיתי.';

  @override
  String get copiedLink => 'הקישור הועתק';

  @override
  String get collapse => 'כיווץ';

  @override
  String get expand => 'הרחבה';

  @override
  String get keyPoints => 'נקודות מרכזיות';

  @override
  String get redFlags => 'סימני אזהרה';

  @override
  String get kbVitalTag => 'מעקב';

  @override
  String get kbVitalTitle => 'הווסת היא סימן חיוני';

  @override
  String get kbVitalLead =>
      'תזמון המחזור, הכמות, הצבע, הכאב ודפוס הדימום — כולם מעבירים מסרים.';

  @override
  String get kbVitalBody1 =>
      'התייחסי לכל וסת כתמונת מצב בריאותית חודשית, כדי לזהות מוקדם דימום כבד, סיכון לאנמיה או כאב מתמשך.';

  @override
  String get kbVitalBody2 =>
      'רישום עקבי הופך תסמינים מעורפלים לנתונים ברי השוואה שאפשר לדון בהם עם רופא/ה.';

  @override
  String get kbVitalBullet1 =>
      'לעקוב אחר שינויים כדי לראות אותם בבהירות, בלי דאגה';

  @override
  String get kbVitalBullet2 => 'דפוסים חשובים יותר מיום חריג אחד';

  @override
  String get kbVitalBullet3 => 'תיאור ברור תומך בהחלטות טובות יותר';

  @override
  String get kbNormalTag => 'יסודות';

  @override
  String get kbNormalTitle => 'להכיר את הטווח הרגיל כדי לזהות שינויים';

  @override
  String get kbNormalLead => 'וסת היא יותר מהשאלה אם הגיעה.';

  @override
  String get kbNormalBody =>
      'בחני יחד את התזמון, המשך, הכמות, הקרישים, הצבע והכאב. שינויים פתאומיים ראויים לתשומת לב.';

  @override
  String get kbNormalBullet1 =>
      'מחזורים של 21-35 ימים נפוצים; הדפוס האישי שלך הוא מה שחשוב';

  @override
  String get kbNormalBullet2 =>
      'וסת נמשכת לרוב 3-7 ימים; דימום מעבר ל-8 ימים נחשב ממושך ומצריך תשומת לב';

  @override
  String get kbNormalBullet3 =>
      '20-80mL למחזור זה נפוץ; כמות גדולה בהרבה עשויה להעיד על סיכון';

  @override
  String get kbNormalBullet4 =>
      'קרישים גדולים תכופים, עייפות, סחרחורת או דליפות לילה — כדאי לרשום';

  @override
  String get kbRiskTag => 'סיכון';

  @override
  String get kbRiskTitle => 'קל להתעלם מדימום כבד';

  @override
  String get kbRiskLead =>
      'דימום כבד אינו סימן לבריאות טובה יותר, ואין להתעלם ממנו.';

  @override
  String get kbRiskBody =>
      'שימי לב אם צריך להחליף מוצרים לעיתים קרובות, אם השינה או העבודה מופרעות, או אם מופיעות עייפות וסחרחורת.';

  @override
  String get kbRiskFlag1 => 'הספגת תחבושת או טמפון מדי שעה, במשך כמה שעות ברצף';

  @override
  String get kbRiskFlag2 => 'החלפת מוצרים במהלך הלילה או שילוב של כמה מוצרים';

  @override
  String get kbRiskFlag3 => 'דימום מעבר ל-7 ימים שמשבש את שגרת היום';

  @override
  String get kbRiskFlag4 => 'עייפות, סחרחורת, דפיקות לב או קוצר נשימה';

  @override
  String get kbTrackTag => 'רשימת בדיקה';

  @override
  String get kbTrackTitle => 'לעקוב אחר 6 ממדים שימושיים';

  @override
  String get kbTrackLead => 'מספיק סט קטן ועקבי של רישומים.';

  @override
  String get kbTrackBody => 'הממדים האלה תומכים בניתוח מגמות ובהתראות סיכון.';

  @override
  String get kbTrackBullet1 => 'תאריך התחלה, תאריך סיום ומשך';

  @override
  String get kbTrackBullet2 => 'כמות יומית או תדירות החלפת מוצרים';

  @override
  String get kbTrackBullet3 => 'צבע וקרישים';

  @override
  String get kbTrackBullet4 => 'עוצמת כאב ושימוש בתרופות';

  @override
  String get kbTrackBullet5 => 'דימום מחוץ לווסת';

  @override
  String get kbTrackBullet6 => 'שינויים באנרגיה ובשינה';

  @override
  String get homeSubtitleActive => 'רישום יומי. טיוטות נשמרות אוטומטית.';

  @override
  String get firstDayGuide =>
      'עברנו לתאריך ההתחלה האחרון שלך. רשמי קודם את היום הזה.';

  @override
  String get earliestDateReached => 'הגעת לתאריך המוקדם ביותר';

  @override
  String get todayReached => 'את כבר ביום הנוכחי';

  @override
  String deletedEvent(Object target) {
    return '$target נמחק';
  }

  @override
  String get undo => 'ביטול פעולה';

  @override
  String get editEvent => 'עריכת אירוע';

  @override
  String get padType => 'סוג תחבושת';

  @override
  String get tamponModel => 'דגם טמפון';

  @override
  String get clotType => 'סוג קריש';

  @override
  String get smallClot => 'קריש קטן';

  @override
  String get largeClot => 'קריש גדול';

  @override
  String get delete => 'מחיקה';

  @override
  String get saveChanges => 'שמירת שינויים';

  @override
  String get recordSaved => 'הרישום נשמר';

  @override
  String get recordSaveFailedDraftKept =>
      'לא ניתן לשלוח. השינויים נשמרו בטיוטה המקומית שלך.';

  @override
  String get recentDays => '14 הימים האחרונים';

  @override
  String get dateStripHint =>
      'הקישי על תאריך כדי לעבור. נקודות מציינות צבע; מספרים מציינים כמות.';

  @override
  String get previousDay => 'היום הקודם';

  @override
  String get nextDay => 'היום הבא';

  @override
  String get today => 'היום';

  @override
  String get switching => 'עובר';

  @override
  String get todayLimit => 'הגעת להיום';

  @override
  String get markColorAndClots => 'סימון צבע וקרישים';

  @override
  String get colorAndSymptoms => 'צבע ותסמינים';

  @override
  String get addSmallClot => '+ קריש קטן';

  @override
  String get addLargeClot => '+ קריש גדול';

  @override
  String get recordedItems => 'פריטים שנרשמו';

  @override
  String get todayRecords => 'הרישומים של היום';

  @override
  String get noRecordsToday => 'אין עדיין רישומים היום.';

  @override
  String get saveRecord => 'שמירת רישום';

  @override
  String get synced => 'סונכרן';

  @override
  String symptomEvent(Object name) {
    return 'תסמין · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'תחבושת · $type · ${volume}mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'טמפון · $model · ${volume}mL';
  }

  @override
  String quotedEvent(Object name) {
    return '\"$name\"';
  }

  @override
  String get symptom => 'תסמין';

  @override
  String get padRecord => 'רישום תחבושת';

  @override
  String get tamponRecord => 'רישום טמפון';

  @override
  String get colorPink => 'ורוד';

  @override
  String get colorRed => 'אדום';

  @override
  String get colorRust => 'חלוד';

  @override
  String get colorDark => 'אדום כהה';

  @override
  String get colorBrown => 'חום';

  @override
  String get draftPending => 'טיוטה ממתינה';

  @override
  String todayTotal(Object volume) {
    return 'סה״כ היום ${volume}mL';
  }

  @override
  String get realtimeVolumeHidden => 'הכמות בזמן אמת מוסתרת';

  @override
  String get clotEstimate => 'הערכת קרישים';

  @override
  String get syncing => 'מסנכרן';

  @override
  String draftSavedAt(Object time) {
    return 'הטיוטה נשמרה $time';
  }

  @override
  String syncedAt(Object time) {
    return 'סונכרן $time';
  }

  @override
  String get cloudRecord => 'רישום בענן';

  @override
  String get quickInput => 'הוספה מהירה';

  @override
  String get additionalInput => 'הוספת עוד';

  @override
  String get precisionInputHint => 'גררי כדי לבחור ערך mL מדויק.';

  @override
  String get quickInputHint => 'הקישי על ערך מוגדר מראש להוספה מהירה.';

  @override
  String addVolume(Object volume) {
    return 'הוספת ${volume}mL';
  }

  @override
  String get tapToAdd => 'הקישי להוספה';

  @override
  String get reviewBeforeSubmit => 'בדיקה לפני שליחה';

  @override
  String get submitAndStart => 'שליחה והתחלת מעקב';

  @override
  String completedProgress(Object current, Object total) {
    return 'הושלמו $current/$total';
  }

  @override
  String get previousQuestion => 'הקודם';

  @override
  String get skip => 'דילוג';

  @override
  String get nextQuestion => 'הבא';

  @override
  String get submittingShort => 'שולח';

  @override
  String get searchAndSelect => 'חיפוש ובחירה';

  @override
  String get uncertain => 'לא בטוחה';

  @override
  String get uncertainOrForgot => 'לא בטוחה / לא זוכרת';

  @override
  String get preferNotToSay => 'מעדיפה לא לענות';

  @override
  String get selectDate => 'בחירת תאריך';

  @override
  String get exactDate => 'תאריך מדויק';

  @override
  String get yearMonthOnly => 'שנה וחודש בלבד';

  @override
  String get year => 'שנה';

  @override
  String get month => 'חודש';

  @override
  String get analysisSubtitleActive => 'סקירת סיכונים ושינויים במחזור.';

  @override
  String loadFailedWithError(Object error) {
    return 'לא ניתן לטעון: $error';
  }

  @override
  String get priorityRisks => 'סיכונים בעדיפות';

  @override
  String get allCycles => 'כל המחזורים';

  @override
  String get cycles => 'מחזורים';

  @override
  String get noCycles => 'אין עדיין מחזורים זמינים לניתוח.';

  @override
  String get moreCycles => 'מחזורים נוספים';

  @override
  String get riskLinkCopied => 'קישור המקור הועתק';

  @override
  String get sharing => 'משתף...';

  @override
  String get share => 'שיתוף';

  @override
  String get scoreUnit => 'נק׳';

  @override
  String get regularity => 'סדירות';

  @override
  String get recentCycle => 'המחזור האחרון';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · $days ימים · ${volume}mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · מרווח של $days ימים';
  }

  @override
  String get sourceAcogVital => 'ACOG: המחזור החודשי כסימן חיוני';

  @override
  String get sourceMayoCycle => 'Mayo Clinic: יסודות המחזור החודשי';

  @override
  String get sourceCdcHeavy => 'CDC: דימום וסתי כבד';

  @override
  String get sourceNhsHeavy => 'NHS: וסת כבדה';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic: דימום וסתי כבד';

  @override
  String get sourceWhoEndometriosis => 'WHO: אנדומטריוזיס';

  @override
  String get ritualRecordSavedTitle => 'נרשם';

  @override
  String get ritualRecordSavedBody => 'נתוני הגוף של היום נשמרו בבטחה.';

  @override
  String get ritualFirstRecordTitle => 'הרישום הראשון שלך';

  @override
  String get ritualFirstRecordBody =>
      'כאן מתחילים נתוני הגוף שלך. המשיכי, והדפוסים יתבהרו.';

  @override
  String get ritualOnboardingTitle => 'פרופיל הגוף שלך מוכן';

  @override
  String get ritualOnboardingBody =>
      'מעכשיו, כל רישום עוזר לך להכיר את עצמך עוד קצת.';

  @override
  String get suggestEntry => 'הציעי רעיון';

  @override
  String get suggestBody =>
      'משהו לא מרגיש נכון, או שיש תכונה שהיית רוצה? הצוות קורא כל הודעה.';

  @override
  String get suggestHint => 'תארי את הרעיון שלך או את הבעיה שנתקלת בה…';

  @override
  String get suggestSend => 'שליחה';

  @override
  String get suggestThanks => 'ההצעה שלך הגיעה לצוות. אנחנו קוראים כל אחת.';

  @override
  String get suggestFailed => 'השליחה נכשלה. נסי שוב.';
}
