// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline =>
      'ইমেইলে সাইন ইন, প্রাথমিক সেটআপ এবং প্রতিদিনের ট্র্যাকিং।';

  @override
  String get connecting => 'সংযোগ করা হচ্ছে...';

  @override
  String get continueAction => 'চালিয়ে যান';

  @override
  String get login => 'সাইন ইন';

  @override
  String get logout => 'সাইন আউট';

  @override
  String get email => 'ইমেইল';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'কোড পাঠান';

  @override
  String get verificationCode => 'যাচাইকরণ কোড';

  @override
  String get verifyAndLogin => 'যাচাই করে সাইন ইন করুন';

  @override
  String get resendCode => 'আবার পাঠান';

  @override
  String get verifyEmail => 'ইমেইল যাচাই করুন';

  @override
  String get enterEmail => 'ইমেইল লিখুন';

  @override
  String get editEmail => 'সম্পাদনা';

  @override
  String get clearEmail => 'ইমেইল মুছুন';

  @override
  String get enterCode => 'যাচাইকরণ কোড লিখুন';

  @override
  String get codePlaceholder => '৬ অঙ্কের কোড লিখুন';

  @override
  String get pasteCode => 'কোড পেস্ট করুন';

  @override
  String get resendAvailable => 'আপনি কোডটি আবার পাঠাতে পারেন';

  @override
  String resendCountdown(int seconds) {
    return '$seconds সেকেন্ড পরে আবার পাঠান';
  }

  @override
  String get devCode => 'ডেভেলপমেন্ট যাচাইকরণ কোড';

  @override
  String get codeCopied => 'যাচাইকরণ কোড কপি হয়েছে';

  @override
  String get copyCode => 'কোড কপি করুন';

  @override
  String get fillAndLogin => 'পূরণ করে সাইন ইন করুন';

  @override
  String get browseEncyclopedia => 'বিশ্বকোষ দেখুন';

  @override
  String get codeResent => 'নতুন যাচাইকরণ কোড পাঠানো হয়েছে';

  @override
  String get clipboardCodeMissing => 'ক্লিপবোর্ডে ৬ অঙ্কের কোনো কোড নেই';

  @override
  String get emailCodeLogin => 'ইমেইল কোড দিয়ে সাইন ইন করুন';

  @override
  String get codeSentDescription =>
      'আপনার ইমেইলে একটি ৬ অঙ্কের যাচাইকরণ কোড পাঠানো হয়েছে।';

  @override
  String get verificationStep => 'যাচাই';

  @override
  String get sendCodeFailed => 'যাচাইকরণ কোড পাঠানো যায়নি। আবার চেষ্টা করুন।';

  @override
  String get invalidOrExpiredCode => 'যাচাইকরণ কোডটি অবৈধ বা মেয়াদোত্তীর্ণ।';

  @override
  String get loginFailed => 'সাইন ইন করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get unexpectedError => 'কিছু একটা সমস্যা হয়েছে। আবার চেষ্টা করুন।';

  @override
  String get codeSentHint => 'এই ইমেইলে একটি কোড পাঠানো হয়েছে।';

  @override
  String get marketingHint => 'আমরা বিপণন ইমেইল পাঠাই না।';

  @override
  String get invalidEmail => 'একটি সঠিক ইমেইল ঠিকানা লিখুন।';

  @override
  String get invalidCode => '৬ অঙ্কের কোড লিখুন।';

  @override
  String get loadFailed => 'লোড করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get homeTab => 'দৈনিক';

  @override
  String get analysisTab => 'বিশ্লেষণ';

  @override
  String get encyclopediaTab => 'বিশ্বকোষ';

  @override
  String get settingsTab => 'সেটিংস';

  @override
  String get homeTitle => 'দৈনিক ট্র্যাকিং';

  @override
  String get homeSubtitle =>
      'Taro অ্যাপের হালকা কার্ড লেআউট ও কোমল ব্যাকগ্রাউন্ড বজায় রাখা হয়েছে।';

  @override
  String get openOnboarding => 'প্রাথমিক সেটআপ চালিয়ে যান';

  @override
  String get viewAnalysis => 'বিশ্লেষণ দেখুন';

  @override
  String get todaySummary => 'আজ';

  @override
  String get signedInAs => 'সাইন ইন করা আছেন';

  @override
  String get analysisTitle => 'বিশ্লেষণ';

  @override
  String get analysisSubtitle =>
      'রেকর্ডগুলো চক্র অনুযায়ী সাজানো হয়, সাথে প্রবণতা ও ঝুঁকির ইঙ্গিত।';

  @override
  String get startAnalysis => 'বিশ্লেষণ শুরু করুন';

  @override
  String get healthScore => 'স্বাস্থ্য স্কোর';

  @override
  String get cycleCount => 'চক্রের সংখ্যা';

  @override
  String get trend => 'প্রবণতা';

  @override
  String get settingsTitle => 'সেটিংস';

  @override
  String get settingsSubtitle => 'অ্যাকাউন্ট, গোপনীয়তা ও ট্র্যাকিং পছন্দ।';

  @override
  String get signedInAccount => 'সাইন ইন করা অ্যাকাউন্ট';

  @override
  String get accountSection => 'অ্যাকাউন্ট';

  @override
  String get privacyLanguageSection => 'গোপনীয়তা ও ভাষা';

  @override
  String get recordDisplaySection => 'ট্র্যাকিং প্রদর্শন';

  @override
  String get supportFeedbackSection => 'সহায়তা ও মতামত';

  @override
  String get nickname => 'ডাকনাম';

  @override
  String get nicknameSaved => 'ডাকনাম সংরক্ষিত হয়েছে';

  @override
  String get saving => 'সংরক্ষণ করা হচ্ছে...';

  @override
  String get saveNickname => 'ডাকনাম সংরক্ষণ করুন';

  @override
  String get tamponHabit => 'আমি ট্যাম্পন ব্যবহার করি';

  @override
  String get tamponHabitHint =>
      'আপনার অ্যাকাউন্টে সিঙ্ক হয় এবং হোম পেজে ট্যাম্পন ট্র্যাকিং দেখাবে কি না তা নির্ধারণ করে';

  @override
  String get showTamponRecords => 'ট্যাম্পন ট্র্যাকিং দেখান';

  @override
  String get hideTamponRecords => 'ট্যাম্পন ট্র্যাকিং লুকান';

  @override
  String researchConsent(Object status) {
    return 'গবেষণায় সম্মতি: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'গবেষণায় সম্মতির অবস্থা: $status';
  }

  @override
  String get consentAgreed => 'সম্মত';

  @override
  String get consentDeclined => 'অসম্মত';

  @override
  String get consentNotSet => 'নির্ধারিত নয়';

  @override
  String get consentUnavailable => 'উপলব্ধ নয়';

  @override
  String get editResearchConsent => 'গবেষণায় সম্মতি পরিবর্তন করুন';

  @override
  String get savingPreferences => 'পছন্দ সংরক্ষণ করা হচ্ছে...';

  @override
  String get preferencesSaveFailed =>
      'সংরক্ষণ করা যায়নি। আগের সেটিংস ফিরিয়ে আনা হয়েছে।';

  @override
  String get displaySettingsSaved => 'প্রদর্শন সেটিংস সংরক্ষিত হয়েছে';

  @override
  String get inputModeSaved => 'ইনপুট পদ্ধতি সংরক্ষিত হয়েছে';

  @override
  String get showPadModule => 'স্যানিটারি প্যাড মডিউল দেখান';

  @override
  String get showPadModuleHint =>
      'শুধু হোম পেজের প্রদর্শনে প্রভাব ফেলে, সংরক্ষিত রেকর্ডে নয়';

  @override
  String get showRealtimeBleeding => 'রিয়েল-টাইম রক্তস্রাবের পরিমাণ দেখান';

  @override
  String get showRealtimeBleedingHint =>
      'শুধু সারাংশ লুকায়, রেকর্ড বা বিশ্লেষণে প্রভাব ফেলে না';

  @override
  String get inputMode => 'ইনপুট মোড';

  @override
  String get inputModeHint =>
      'নির্ভুল মোডে স্লাইডার দিয়ে রক্তস্রাবের পরিমাণ ঠিক করা হয়। দ্রুত মোডে ট্যাপ করে যোগ করার বোতাম থাকে।';

  @override
  String get padPrecisionMode => 'স্যানিটারি প্যাড নির্ভুল মোড';

  @override
  String get tamponPrecisionMode => 'ট্যাম্পন নির্ভুল মোড';

  @override
  String get dragSliderInput => 'রেকর্ড করতে স্লাইডার টানুন';

  @override
  String get quickButtonInput => 'দ্রুত যোগ করতে বোতামে ট্যাপ করুন';

  @override
  String get padPrecisionPreview => 'স্যানিটারি প্যাড নির্ভুল মোডের প্রিভিউ';

  @override
  String get tamponPrecisionPreview => 'ট্যাম্পন নির্ভুল মোডের প্রিভিউ';

  @override
  String get previewSpecifications => 'মাপ ও পরিমাণের প্রিভিউ দেখুন';

  @override
  String get previewTamponHeight => 'মডেল ও ভেজার উচ্চতার প্রিভিউ দেখুন';

  @override
  String get previewEnabledEffect => 'চালু মোডের প্রিভিউ দেখুন';

  @override
  String get padPreviewTitle => 'স্যানিটারি প্যাড · নির্ভুল মোডের প্রিভিউ';

  @override
  String get tamponPreviewTitle => 'ট্যাম্পন · নির্ভুল মোডের প্রিভিউ';

  @override
  String get precisionEnabledCaption =>
      'নির্ভুল ইনপুট চালু আছে। হোম পেজেও একই মাপ ও স্লাইডার নিয়ন্ত্রণ ব্যবহৃত হয়।';

  @override
  String get tamponPrecisionEnabledCaption =>
      'নির্ভুল ইনপুট চালু আছে। রক্তস্রাবের পরিমাণের সাথে ভেজার উচ্চতা বদলায়।';

  @override
  String get quickModeCaption =>
      'দ্রুত মোড চালু আছে। হোম পেজে স্লাইডার ইনপুট ব্যবহার করতে নির্ভুল মোড চালু করুন।';

  @override
  String get padUnit => 'mL / প্যাড';

  @override
  String get tamponUnit => 'mL / ট্যাম্পন';

  @override
  String get padLiner => 'লাইনার';

  @override
  String get padDay => 'দিনের';

  @override
  String get padNight => 'রাতের';

  @override
  String get padPants => 'পিরিয়ড আন্ডারওয়্যার';

  @override
  String get tamponMini => 'মিনি';

  @override
  String get tamponRegular => 'রেগুলার';

  @override
  String get tamponLarge => 'লার্জ';

  @override
  String get tamponSuper => 'সুপার';

  @override
  String get pad => 'স্যানিটারি প্যাড';

  @override
  String get tampon => 'ট্যাম্পন';

  @override
  String bleedingVolume(Object volume) {
    return 'পরিমাণ $volume';
  }

  @override
  String get volumeLow => 'কম';

  @override
  String get volumeMedium => 'মাঝারি';

  @override
  String get volumeHigh => 'বেশি';

  @override
  String get preview => 'প্রিভিউ';

  @override
  String get done => 'সম্পন্ন';

  @override
  String get submitFeedback => 'মতামত পাঠান';

  @override
  String get deleteAccount => 'অ্যাকাউন্ট মুছুন';

  @override
  String get deleteAccountDescription =>
      'অ্যাকাউন্ট মুছলে আপনি সাথে সাথে সাইন আউট হয়ে যাবেন। একই ইমেইলে আবার নিবন্ধন করলে নতুন অ্যাকাউন্ট তৈরি হবে, বর্তমান ডেটা ফিরে আসবে না।';

  @override
  String get confirmCurrentEmail =>
      'মুছে ফেলা নিশ্চিত করতে আপনার বর্তমান ইমেইল লিখুন:';

  @override
  String get confirmEmail => 'ইমেইল নিশ্চিত করুন';

  @override
  String get deletingAccountState =>
      'আপনার অ্যাকাউন্ট মুছে বর্তমান সেশন পরিষ্কার করা হচ্ছে...';

  @override
  String get cancel => 'বাতিল';

  @override
  String get deleting => 'মোছা হচ্ছে...';

  @override
  String get confirmDelete => 'মুছে ফেলা নিশ্চিত করুন';

  @override
  String get confirmDeleteEmailError =>
      'মুছে ফেলা নিশ্চিত করতে বর্তমানে সাইন ইন করা ইমেইলটি লিখুন';

  @override
  String get accountDeleted =>
      'অ্যাকাউন্ট মুছে ফেলা হয়েছে। আবার নিবন্ধন করলে নতুন অ্যাকাউন্ট তৈরি হবে।';

  @override
  String get guestBanner =>
      'অতিথি মোড: বিশ্বকোষ দেখা যাবে, তবে ট্র্যাকিং ও বিশ্লেষণের জন্য সাইন ইন প্রয়োজন।';

  @override
  String get goToLogin => 'সাইন ইন';

  @override
  String get continueAfterLogin => 'সাইন ইন করে চালিয়ে যান';

  @override
  String get loginRequired => 'এই সুবিধা ব্যবহার করতে সাইন ইন করুন।';

  @override
  String get loginBenefitDescription =>
      'দৈনিক রেকর্ড সংরক্ষণ, বিশ্লেষণ দেখা এবং বিভিন্ন ডিভাইসে ডেটা সিঙ্ক করতে সাইন ইন করুন।';

  @override
  String get loginBenefitRecords => 'আপনার রেকর্ড নিরাপদ রাখুন';

  @override
  String get loginBenefitAnalysis => 'স্বয়ংক্রিয়ভাবে চক্র বিশ্লেষণ';

  @override
  String get loginBenefitSync => 'সব ডিভাইসে সিঙ্ক';

  @override
  String get browseFirst => 'আগে ঘুরে দেখুন';

  @override
  String get language => 'ভাষা';

  @override
  String get languageSystem => 'সিস্টেম';

  @override
  String get languageZh => 'চীনা';

  @override
  String get languageEn => 'ইংরেজি';

  @override
  String get apiBaseUrl => 'API বেস URL';

  @override
  String get copyTokenHint =>
      'Flutter ক্লায়েন্ট Bearer টোকেন প্রমাণীকরণ ব্যবহার করে, কুকির উপর নির্ভর করে না।';

  @override
  String get loggedOut => 'সাইন আউট হয়েছে';

  @override
  String get onboardingTitle => 'প্রাথমিক সেটআপ';

  @override
  String get onboardingSubtitle =>
      'রিপোজিটরিতে প্রাথমিক সেটআপের সম্পূর্ণ API আগে থেকেই আছে। Flutter প্রথমে একটি অস্থায়ী পেজ রাখে, পরে Taro ফ্লো অনুসরণ করতে পারে।';

  @override
  String get goToHome => 'হোমে যান';

  @override
  String get unknown => 'নির্ধারিত নয়';

  @override
  String get authenticated => 'সাইন ইন করা';

  @override
  String get notAuthenticated => 'সাইন আউট করা';

  @override
  String get useTampon => 'ট্যাম্পন মডিউল চালু করুন';

  @override
  String get refresh => 'রিফ্রেশ';

  @override
  String get loading => 'লোড হচ্ছে...';

  @override
  String get retry => 'আবার চেষ্টা করুন';

  @override
  String get guestGateTitle => 'সাইন ইন প্রয়োজন';

  @override
  String get guestGateDescription =>
      'বিশ্বকোষ সবার জন্য উন্মুক্ত। ট্র্যাকিং, বিশ্লেষণ ও সেটিংসের জন্য সাইন ইন প্রয়োজন।';

  @override
  String get backToEncyclopedia => 'বিশ্বকোষে ফিরে যান';

  @override
  String get feedbackTitle => 'মতামত';

  @override
  String get feedbackType => 'সমস্যার ধরন';

  @override
  String get feedbackBug => 'ত্রুটি';

  @override
  String get feedbackExperience => 'ব্যবহারের অভিজ্ঞতা';

  @override
  String get feedbackFeature => 'ফিচারের অনুরোধ';

  @override
  String get feedbackContent => 'বিষয়বস্তু';

  @override
  String get feedbackOther => 'অন্যান্য';

  @override
  String get feedbackSubmitted => 'জমা দেওয়া হয়েছে';

  @override
  String get feedbackDraftRestored => 'আগের খসড়া ফিরিয়ে আনা হয়েছে';

  @override
  String get feedbackDraftHint => 'খসড়া স্বয়ংক্রিয়ভাবে সংরক্ষিত হয়';

  @override
  String feedbackDraftSaved(Object time) {
    return 'খসড়া সংরক্ষিত $time';
  }

  @override
  String get feedbackDescription => 'বিবরণ';

  @override
  String get feedbackDescriptionHint =>
      'আপনি কী করেছিলেন, কী আশা করেছিলেন এবং কী দেখলেন তা লিখুন';

  @override
  String get feedbackSpecificHint =>
      'বিস্তারিত তথ্য আমাদের খতিয়ে দেখতে সাহায্য করে';

  @override
  String get feedbackMinimumHint => 'অন্তত ৫টি অক্ষর লিখুন';

  @override
  String get feedbackContact => 'যোগাযোগ (ঐচ্ছিক)';

  @override
  String get feedbackContactHint => 'ইমেইল / WeChat / ফোন';

  @override
  String get submitting => 'জমা দেওয়া হচ্ছে...';

  @override
  String get cycleDetail => 'চক্রের বিবরণ';

  @override
  String get cycleShareCopied => 'চক্র শেয়ারের পাথ কপি হয়েছে';

  @override
  String get cycleSummaryCopied => 'চক্রের সারাংশ কপি হয়েছে';

  @override
  String get copyCycleSummary => 'চক্রের সারাংশ কপি করুন';

  @override
  String get explanationLinkCopied => 'ব্যাখ্যার লিংক কপি হয়েছে';

  @override
  String get dailyDetails => 'দৈনিক বিবরণ';

  @override
  String get noBleedingDays =>
      'এই চক্রে রক্তস্রাবের কোনো দিন রেকর্ড করা হয়নি।';

  @override
  String get productSettlement => 'পণ্যের সারাংশ';

  @override
  String get cycleLoadFailed => 'চক্রের বিবরণ লোড করা যায়নি';

  @override
  String daysAndVolume(Object days, Object volume) {
    return '$days দিন · ${volume}mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'রং $color · জমাট রক্ত $clot · উপসর্গ $symptoms';
  }

  @override
  String get notRecorded => 'রেকর্ড নেই';

  @override
  String get level => 'মাত্রা';

  @override
  String get distribution => 'বণ্টন';

  @override
  String get color => 'রং';

  @override
  String get clot => 'জমাট রক্ত';

  @override
  String get distributionAbnormal => 'বণ্টনে অস্বাভাবিকতা';

  @override
  String get colorAbnormal => 'রঙে অস্বাভাবিকতা';

  @override
  String get clotAbnormal => 'জমাট রক্তে অস্বাভাবিকতা';

  @override
  String get trendStable => 'সামগ্রিক প্রবণতা স্থিতিশীল';

  @override
  String summaryHighlights(Object highlights) {
    return 'মূল বিষয়: $highlights';
  }

  @override
  String get encyclopediaTitle => 'বিশ্বকোষ';

  @override
  String get encyclopediaSubtitle => 'পরিমাণ, ঝুঁকি ও পরিবর্তন বুঝুন।';

  @override
  String get encyclopediaNote => 'স্বাস্থ্য নোট';

  @override
  String get encyclopediaHeroTitle => 'মাসিকের পরিমাণ পরিষ্কারভাবে বুঝুন';

  @override
  String get encyclopediaHeroBody =>
      'রক্তপাতের পরিমাণ বোঝা যায়, অনুমানও করা যায়। এটি একটি সত্যিকারের স্বাস্থ্য সংকেত।';

  @override
  String get copiedLink => 'লিংক কপি হয়েছে';

  @override
  String get collapse => 'সংকুচিত করুন';

  @override
  String get expand => 'প্রসারিত করুন';

  @override
  String get keyPoints => 'মূল বিষয়';

  @override
  String get redFlags => 'সতর্কসংকেত';

  @override
  String get kbVitalTag => 'ট্র্যাকিং';

  @override
  String get kbVitalTitle => 'মাসিক একটি গুরুত্বপূর্ণ স্বাস্থ্য সংকেত';

  @override
  String get kbVitalLead =>
      'চক্রের সময়, পরিমাণ, রং, ব্যথা ও রক্তস্রাবের ধরন—সবকিছুতেই সংকেত থাকে।';

  @override
  String get kbVitalBody1 =>
      'প্রতিটি পিরিয়ডকে মাসিক স্বাস্থ্যের এক ঝলক হিসেবে দেখুন, যাতে অতিরিক্ত রক্তস্রাব, রক্তস্বল্পতার ঝুঁকি বা দীর্ঘস্থায়ী ব্যথা আগেভাগে ধরা পড়ে।';

  @override
  String get kbVitalBody2 =>
      'নিয়মিত রেকর্ড অস্পষ্ট উপসর্গকে তুলনাযোগ্য ডেটায় পরিণত করে, যা নিয়ে আপনি চিকিৎসকের সাথে কথা বলতে পারেন।';

  @override
  String get kbVitalBullet1 =>
      'পরিবর্তনগুলো লিখে রাখুন, যাতে নিশ্চিন্তে স্পষ্ট দেখতে পান';

  @override
  String get kbVitalBullet2 =>
      'একদিনের অস্বাভাবিকতার চেয়ে ধরন বেশি গুরুত্বপূর্ণ';

  @override
  String get kbVitalBullet3 => 'স্পষ্ট বর্ণনা ভালো সিদ্ধান্তে সাহায্য করে';

  @override
  String get kbNormalTag => 'মৌলিক বিষয়';

  @override
  String get kbNormalTitle => 'স্বাভাবিক সীমা জানুন, যাতে পরিবর্তন চিনতে পারেন';

  @override
  String get kbNormalLead => 'পিরিয়ড মানে শুধু আসা বা না আসা নয়।';

  @override
  String get kbNormalBody =>
      'সময়, স্থায়িত্ব, পরিমাণ, জমাট রক্ত, রং ও ব্যথা একসাথে দেখুন। হঠাৎ পরিবর্তনে মনোযোগ দেওয়া দরকার।';

  @override
  String get kbNormalBullet1 =>
      '২১-৩৫ দিনের চক্র সাধারণ; আপনার নিজের ধরনই বেশি গুরুত্বপূর্ণ';

  @override
  String get kbNormalBullet2 =>
      'পিরিয়ড সাধারণত ৩-৭ দিন থাকে; ৮ দিনের বেশি রক্তস্রাব দীর্ঘস্থায়ী, এতে মনোযোগ দিন';

  @override
  String get kbNormalBullet3 =>
      'প্রতি চক্রে 20-80mL সাধারণ; এর চেয়ে অনেক বেশি হলে ঝুঁকির ইঙ্গিত হতে পারে';

  @override
  String get kbNormalBullet4 =>
      'প্রায়ই বড় জমাট রক্ত, ক্লান্তি, মাথা ঘোরা বা রাতে লিক হওয়া রেকর্ড করার মতো';

  @override
  String get kbRiskTag => 'ঝুঁকি';

  @override
  String get kbRiskTitle => 'অতিরিক্ত রক্তস্রাব সহজেই উপেক্ষিত হয়';

  @override
  String get kbRiskLead =>
      'বেশি স্রাব ভালো স্বাস্থ্যের লক্ষণ নয়, একে উপেক্ষা করা উচিত নয়।';

  @override
  String get kbRiskBody =>
      'যদি ঘন ঘন পণ্য বদলাতে হয়, ঘুম বা কাজে ব্যাঘাত ঘটে, অথবা ক্লান্তি ও মাথা ঘোরা দেখা দেয়, তবে মনোযোগ দিন।';

  @override
  String get kbRiskFlag1 =>
      'কয়েক ঘণ্টা ধরে প্রতি ঘণ্টায় একটি প্যাড বা ট্যাম্পন ভিজে যাওয়া';

  @override
  String get kbRiskFlag2 =>
      'রাতে পণ্য বদলাতে হওয়া বা একাধিক পণ্য একসাথে ব্যবহার করা';

  @override
  String get kbRiskFlag3 =>
      '৭ দিনের বেশি রক্তস্রাব যা দৈনন্দিন জীবন ব্যাহত করে';

  @override
  String get kbRiskFlag4 => 'ক্লান্তি, মাথা ঘোরা, বুক ধড়ফড় বা শ্বাসকষ্ট';

  @override
  String get kbTrackTag => 'চেকলিস্ট';

  @override
  String get kbTrackTitle => '৬টি দরকারি দিক ট্র্যাক করুন';

  @override
  String get kbTrackLead => 'অল্প কিন্তু নিয়মিত রেকর্ডই যথেষ্ট।';

  @override
  String get kbTrackBody =>
      'এই দিকগুলো প্রবণতা বিশ্লেষণ ও ঝুঁকির ইঙ্গিতে সাহায্য করে।';

  @override
  String get kbTrackBullet1 => 'শুরুর তারিখ, শেষের তারিখ ও স্থায়িত্ব';

  @override
  String get kbTrackBullet2 => 'দৈনিক পরিমাণ বা পণ্য বদলানোর হার';

  @override
  String get kbTrackBullet3 => 'রং ও জমাট রক্ত';

  @override
  String get kbTrackBullet4 => 'ব্যথার মাত্রা ও ওষুধ ব্যবহার';

  @override
  String get kbTrackBullet5 => 'পিরিয়ডের বাইরে রক্তস্রাব';

  @override
  String get kbTrackBullet6 => 'শক্তি ও ঘুমের পরিবর্তন';

  @override
  String get homeSubtitleActive =>
      'প্রতিদিন ট্র্যাক করুন। খসড়া স্বয়ংক্রিয়ভাবে সংরক্ষিত হয়।';

  @override
  String get firstDayGuide =>
      'আপনার সর্বশেষ শুরুর তারিখে চলে আসা হয়েছে। আগে এই দিনটি রেকর্ড করুন।';

  @override
  String get earliestDateReached => 'সবচেয়ে পুরোনো তারিখে পৌঁছেছেন';

  @override
  String get todayReached => 'আপনি ইতিমধ্যে আজকের দিনে আছেন';

  @override
  String deletedEvent(Object target) {
    return '$target মুছে ফেলা হয়েছে';
  }

  @override
  String get undo => 'পূর্বাবস্থায় ফেরান';

  @override
  String get editEvent => 'ঘটনা সম্পাদনা';

  @override
  String get padType => 'প্যাডের ধরন';

  @override
  String get tamponModel => 'ট্যাম্পন মডেল';

  @override
  String get clotType => 'জমাট রক্তের ধরন';

  @override
  String get smallClot => 'ছোট জমাট রক্ত';

  @override
  String get largeClot => 'বড় জমাট রক্ত';

  @override
  String get delete => 'মুছুন';

  @override
  String get saveChanges => 'পরিবর্তন সংরক্ষণ করুন';

  @override
  String get recordSaved => 'রেকর্ড সংরক্ষিত হয়েছে';

  @override
  String get recordSaveFailedDraftKept =>
      'জমা দেওয়া যায়নি। পরিবর্তনগুলো আপনার স্থানীয় খসড়ায় রাখা আছে।';

  @override
  String get recentDays => 'গত ১৪ দিন';

  @override
  String get dateStripHint =>
      'তারিখ বদলাতে ট্যাপ করুন। বিন্দু রং দেখায়, সংখ্যা পরিমাণ দেখায়।';

  @override
  String get previousDay => 'আগের দিন';

  @override
  String get nextDay => 'পরের দিন';

  @override
  String get today => 'আজ';

  @override
  String get switching => 'পরিবর্তন হচ্ছে';

  @override
  String get todayLimit => 'আজকের দিনে পৌঁছেছেন';

  @override
  String get markColorAndClots => 'রং ও জমাট রক্ত চিহ্নিত করুন';

  @override
  String get colorAndSymptoms => 'রং ও উপসর্গ';

  @override
  String get addSmallClot => '+ ছোট জমাট রক্ত';

  @override
  String get addLargeClot => '+ বড় জমাট রক্ত';

  @override
  String get recordedItems => 'রেকর্ড করা আইটেম';

  @override
  String get todayRecords => 'আজকের রেকর্ড';

  @override
  String get noRecordsToday => 'আজ এখনও কোনো রেকর্ড নেই।';

  @override
  String get saveRecord => 'রেকর্ড সংরক্ষণ করুন';

  @override
  String get synced => 'সিঙ্ক হয়েছে';

  @override
  String symptomEvent(Object name) {
    return 'উপসর্গ · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'প্যাড · $type · ${volume}mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'ট্যাম্পন · $model · ${volume}mL';
  }

  @override
  String quotedEvent(Object name) {
    return '\"$name\"';
  }

  @override
  String get symptom => 'উপসর্গ';

  @override
  String get padRecord => 'প্যাড রেকর্ড';

  @override
  String get tamponRecord => 'ট্যাম্পন রেকর্ড';

  @override
  String get colorPink => 'গোলাপি';

  @override
  String get colorRed => 'লাল';

  @override
  String get colorRust => 'মরচে লাল';

  @override
  String get colorDark => 'গাঢ় লাল';

  @override
  String get colorBrown => 'বাদামি';

  @override
  String get draftPending => 'খসড়া বাকি';

  @override
  String todayTotal(Object volume) {
    return 'আজ মোট ${volume}mL';
  }

  @override
  String get realtimeVolumeHidden => 'রিয়েল-টাইম পরিমাণ লুকানো';

  @override
  String get clotEstimate => 'জমাট রক্তের আনুমানিক হিসাব';

  @override
  String get syncing => 'সিঙ্ক হচ্ছে';

  @override
  String draftSavedAt(Object time) {
    return 'খসড়া সংরক্ষিত $time';
  }

  @override
  String syncedAt(Object time) {
    return 'সিঙ্ক হয়েছে $time';
  }

  @override
  String get cloudRecord => 'ক্লাউড রেকর্ড';

  @override
  String get quickInput => 'দ্রুত যোগ';

  @override
  String get additionalInput => 'আরও যোগ করুন';

  @override
  String get precisionInputHint => 'নির্দিষ্ট mL মান বেছে নিতে টানুন।';

  @override
  String get quickInputHint => 'দ্রুত যোগ করতে একটি প্রিসেটে ট্যাপ করুন।';

  @override
  String addVolume(Object volume) {
    return '${volume}mL যোগ করুন';
  }

  @override
  String get tapToAdd => 'যোগ করতে ট্যাপ করুন';

  @override
  String get reviewBeforeSubmit => 'জমা দেওয়ার আগে দেখে নিন';

  @override
  String get submitAndStart => 'জমা দিন ও ট্র্যাকিং শুরু করুন';

  @override
  String completedProgress(Object current, Object total) {
    return 'সম্পন্ন $current/$total';
  }

  @override
  String get previousQuestion => 'আগের';

  @override
  String get skip => 'এড়িয়ে যান';

  @override
  String get nextQuestion => 'পরের';

  @override
  String get submittingShort => 'জমা হচ্ছে';

  @override
  String get searchAndSelect => 'খুঁজুন ও বেছে নিন';

  @override
  String get uncertain => 'নিশ্চিত নই';

  @override
  String get uncertainOrForgot => 'নিশ্চিত নই / মনে নেই';

  @override
  String get preferNotToSay => 'বলতে চাই না';

  @override
  String get selectDate => 'তারিখ বেছে নিন';

  @override
  String get exactDate => 'সঠিক তারিখ';

  @override
  String get yearMonthOnly => 'শুধু বছর ও মাস';

  @override
  String get year => 'বছর';

  @override
  String get month => 'মাস';

  @override
  String get analysisSubtitleActive => 'ঝুঁকি ও চক্রের পরিবর্তন দেখুন।';

  @override
  String loadFailedWithError(Object error) {
    return 'লোড করা যায়নি: $error';
  }

  @override
  String get priorityRisks => 'অগ্রাধিকারের ঝুঁকি';

  @override
  String get allCycles => 'সব চক্র';

  @override
  String get cycles => 'চক্র';

  @override
  String get noCycles => 'বিশ্লেষণের জন্য এখনও কোনো চক্র নেই।';

  @override
  String get moreCycles => 'আরও চক্র';

  @override
  String get riskLinkCopied => 'রেফারেন্স লিংক কপি হয়েছে';

  @override
  String get sharing => 'শেয়ার করা হচ্ছে...';

  @override
  String get share => 'শেয়ার';

  @override
  String get scoreUnit => 'পয়েন্ট';

  @override
  String get regularity => 'নিয়মিততা';

  @override
  String get recentCycle => 'সাম্প্রতিক চক্র';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · $days দিন · ${volume}mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · $days দিনের ব্যবধান';
  }

  @override
  String get sourceAcogVital =>
      'ACOG: মাসিক চক্র একটি গুরুত্বপূর্ণ স্বাস্থ্য সংকেত';

  @override
  String get sourceMayoCycle => 'Mayo Clinic: মাসিক চক্রের মৌলিক বিষয়';

  @override
  String get sourceCdcHeavy => 'CDC: অতিরিক্ত মাসিক রক্তস্রাব';

  @override
  String get sourceNhsHeavy => 'NHS: ভারী পিরিয়ড';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic: অতিরিক্ত মাসিক রক্তস্রাব';

  @override
  String get sourceWhoEndometriosis => 'WHO: এন্ডোমেট্রিওসিস';

  @override
  String get ritualRecordSavedTitle => 'রেকর্ড হয়েছে';

  @override
  String get ritualRecordSavedBody =>
      'আজকের শরীরের ডেটা নিরাপদে সংরক্ষিত হয়েছে।';

  @override
  String get ritualFirstRecordTitle => 'আপনার প্রথম রেকর্ড';

  @override
  String get ritualFirstRecordBody =>
      'এখান থেকেই আপনার শরীরের ডেটা শুরু। চালিয়ে যান, ধরনগুলো ধীরে ধীরে ফুটে উঠবে।';

  @override
  String get ritualOnboardingTitle => 'আপনার শরীরের প্রোফাইল তৈরি';

  @override
  String get ritualOnboardingBody =>
      'এখন থেকে প্রতিটি এন্ট্রি আপনাকে নিজেকে আরেকটু ভালোভাবে বুঝতে সাহায্য করবে।';

  @override
  String get suggestEntry => 'একটি আইডিয়া জানান';

  @override
  String get suggestBody =>
      'কিছু ঠিক লাগছে না, বা কোনো ফিচার চান? আমাদের দল প্রতিটি বার্তা পড়ে।';

  @override
  String get suggestHint => 'আপনার আইডিয়া বা যে সমস্যায় পড়েছেন তা লিখুন…';

  @override
  String get suggestSend => 'পাঠান';

  @override
  String get suggestThanks =>
      'আপনার পরামর্শ দলের কাছে পৌঁছেছে। আমরা প্রতিটি পরামর্শ পড়ি।';

  @override
  String get suggestFailed => 'পাঠানো যায়নি। আবার চেষ্টা করুন।';
}
