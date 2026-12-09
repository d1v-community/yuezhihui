// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline =>
      'ईमेल से साइन इन, शुरुआती सेटअप और रोज़ाना ट्रैकिंग।';

  @override
  String get connecting => 'कनेक्ट हो रहा है...';

  @override
  String get continueAction => 'जारी रखें';

  @override
  String get login => 'साइन इन करें';

  @override
  String get logout => 'साइन आउट करें';

  @override
  String get email => 'ईमेल';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'कोड भेजें';

  @override
  String get verificationCode => 'सत्यापन कोड';

  @override
  String get verifyAndLogin => 'सत्यापित करें और साइन इन करें';

  @override
  String get resendCode => 'फिर से भेजें';

  @override
  String get verifyEmail => 'ईमेल सत्यापित करें';

  @override
  String get enterEmail => 'ईमेल दर्ज करें';

  @override
  String get editEmail => 'बदलें';

  @override
  String get clearEmail => 'ईमेल हटाएँ';

  @override
  String get enterCode => 'सत्यापन कोड दर्ज करें';

  @override
  String get codePlaceholder => '6 अंकों का कोड दर्ज करें';

  @override
  String get pasteCode => 'कोड पेस्ट करें';

  @override
  String get resendAvailable => 'आप कोड फिर से भेज सकती हैं';

  @override
  String resendCountdown(int seconds) {
    return '$seconds सेकंड में फिर से भेजें';
  }

  @override
  String get devCode => 'डेवलपमेंट सत्यापन कोड';

  @override
  String get codeCopied => 'सत्यापन कोड कॉपी हो गया';

  @override
  String get copyCode => 'कोड कॉपी करें';

  @override
  String get fillAndLogin => 'भरें और साइन इन करें';

  @override
  String get browseEncyclopedia => 'ज्ञानकोश देखें';

  @override
  String get codeResent => 'नया सत्यापन कोड भेज दिया गया है';

  @override
  String get clipboardCodeMissing => 'क्लिपबोर्ड में 6 अंकों का कोड नहीं है';

  @override
  String get emailCodeLogin => 'ईमेल कोड से साइन इन करें';

  @override
  String get codeSentDescription =>
      'आपके ईमेल पर 6 अंकों का सत्यापन कोड भेजा गया है।';

  @override
  String get verificationStep => 'सत्यापन';

  @override
  String get sendCodeFailed =>
      'सत्यापन कोड नहीं भेजा जा सका। कृपया फिर से कोशिश करें।';

  @override
  String get invalidOrExpiredCode =>
      'सत्यापन कोड अमान्य है या उसकी समय-सीमा समाप्त हो गई है।';

  @override
  String get loginFailed => 'साइन इन नहीं हो सका। कृपया फिर से कोशिश करें।';

  @override
  String get unexpectedError => 'कुछ गड़बड़ हो गई। कृपया फिर से कोशिश करें।';

  @override
  String get codeSentHint => 'इस ईमेल पर कोड भेजा गया है।';

  @override
  String get marketingHint => 'हम मार्केटिंग ईमेल नहीं भेजते।';

  @override
  String get invalidEmail => 'मान्य ईमेल पता दर्ज करें।';

  @override
  String get invalidCode => '6 अंकों का कोड दर्ज करें।';

  @override
  String get loadFailed => 'लोड नहीं हो सका। कृपया फिर से कोशिश करें।';

  @override
  String get homeTab => 'रोज़ाना';

  @override
  String get analysisTab => 'विश्लेषण';

  @override
  String get encyclopediaTab => 'ज्ञानकोश';

  @override
  String get settingsTab => 'सेटिंग्स';

  @override
  String get homeTitle => 'रोज़ाना ट्रैकिंग';

  @override
  String get homeSubtitle =>
      'Taro ऐप जैसा हल्का कार्ड लेआउट और कोमल बैकग्राउंड बरकरार है।';

  @override
  String get openOnboarding => 'शुरुआती सेटअप जारी रखें';

  @override
  String get viewAnalysis => 'विश्लेषण देखें';

  @override
  String get todaySummary => 'आज';

  @override
  String get signedInAs => 'इस रूप में साइन इन';

  @override
  String get analysisTitle => 'विश्लेषण';

  @override
  String get analysisSubtitle =>
      'रिकॉर्ड को चक्रों में बाँटा जाता है, साथ में रुझान और जोखिम संकेत मिलते हैं।';

  @override
  String get startAnalysis => 'विश्लेषण शुरू करें';

  @override
  String get healthScore => 'स्वास्थ्य स्कोर';

  @override
  String get cycleCount => 'चक्रों की संख्या';

  @override
  String get trend => 'रुझान';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get settingsSubtitle => 'खाता, गोपनीयता और ट्रैकिंग प्राथमिकताएँ।';

  @override
  String get signedInAccount => 'साइन इन किया हुआ खाता';

  @override
  String get accountSection => 'खाता';

  @override
  String get privacyLanguageSection => 'गोपनीयता और भाषा';

  @override
  String get recordDisplaySection => 'ट्रैकिंग प्रदर्शन';

  @override
  String get supportFeedbackSection => 'सहायता और प्रतिक्रिया';

  @override
  String get nickname => 'उपनाम';

  @override
  String get nicknameSaved => 'उपनाम सहेजा गया';

  @override
  String get saving => 'सहेजा जा रहा है...';

  @override
  String get saveNickname => 'उपनाम सहेजें';

  @override
  String get tamponHabit => 'मैं टैम्पॉन इस्तेमाल करती हूँ';

  @override
  String get tamponHabitHint =>
      'आपके खाते में सिंक होता है और तय करता है कि होम पेज पर टैम्पॉन ट्रैकिंग दिखे या नहीं';

  @override
  String get showTamponRecords => 'टैम्पॉन ट्रैकिंग दिखाएँ';

  @override
  String get hideTamponRecords => 'टैम्पॉन ट्रैकिंग छिपाएँ';

  @override
  String researchConsent(Object status) {
    return 'शोध सहमति: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'शोध सहमति की स्थिति: $status';
  }

  @override
  String get consentAgreed => 'सहमत';

  @override
  String get consentDeclined => 'असहमत';

  @override
  String get consentNotSet => 'तय नहीं';

  @override
  String get consentUnavailable => 'उपलब्ध नहीं';

  @override
  String get editResearchConsent => 'शोध सहमति बदलें';

  @override
  String get savingPreferences => 'प्राथमिकताएँ सहेजी जा रही हैं...';

  @override
  String get preferencesSaveFailed =>
      'सहेजा नहीं जा सका। पिछली सेटिंग्स बहाल कर दी गईं।';

  @override
  String get displaySettingsSaved => 'प्रदर्शन सेटिंग्स सहेजी गईं';

  @override
  String get inputModeSaved => 'इनपुट तरीका सहेजा गया';

  @override
  String get showPadModule => 'सैनिटरी पैड मॉड्यूल दिखाएँ';

  @override
  String get showPadModuleHint =>
      'सिर्फ़ होम पेज के प्रदर्शन पर असर, सहेजे गए रिकॉर्ड पर नहीं';

  @override
  String get showRealtimeBleeding => 'रीयल-टाइम रक्तस्राव मात्रा दिखाएँ';

  @override
  String get showRealtimeBleedingHint =>
      'सिर्फ़ सारांश छिपता है, रिकॉर्ड या विश्लेषण पर असर नहीं पड़ता';

  @override
  String get inputMode => 'इनपुट मोड';

  @override
  String get inputModeHint =>
      'सटीक मोड में स्लाइडर से रक्तस्राव की मात्रा तय होती है। त्वरित मोड में टैप करके जोड़ने वाले बटन होते हैं।';

  @override
  String get padPrecisionMode => 'सैनिटरी पैड सटीक मोड';

  @override
  String get tamponPrecisionMode => 'टैम्पॉन सटीक मोड';

  @override
  String get dragSliderInput => 'रिकॉर्ड करने के लिए स्लाइडर खींचें';

  @override
  String get quickButtonInput => 'जल्दी जोड़ने के लिए बटन टैप करें';

  @override
  String get padPrecisionPreview => 'सैनिटरी पैड सटीक मोड पूर्वावलोकन';

  @override
  String get tamponPrecisionPreview => 'टैम्पॉन सटीक मोड पूर्वावलोकन';

  @override
  String get previewSpecifications => 'आकार और मात्रा का पूर्वावलोकन देखें';

  @override
  String get previewTamponHeight =>
      'मॉडल और भीगने की ऊँचाई का पूर्वावलोकन देखें';

  @override
  String get previewEnabledEffect => 'चालू मोड का पूर्वावलोकन देखें';

  @override
  String get padPreviewTitle => 'सैनिटरी पैड · सटीक मोड पूर्वावलोकन';

  @override
  String get tamponPreviewTitle => 'टैम्पॉन · सटीक मोड पूर्वावलोकन';

  @override
  String get precisionEnabledCaption =>
      'सटीक इनपुट चालू है। होम पेज पर भी यही आकार और स्लाइडर नियंत्रण इस्तेमाल होते हैं।';

  @override
  String get tamponPrecisionEnabledCaption =>
      'सटीक इनपुट चालू है। रक्तस्राव की मात्रा के साथ भीगने की ऊँचाई बदलती है।';

  @override
  String get quickModeCaption =>
      'त्वरित मोड चालू है। होम पेज पर स्लाइडर इनपुट के लिए सटीक मोड चालू करें।';

  @override
  String get padUnit => 'mL / पैड';

  @override
  String get tamponUnit => 'mL / टैम्पॉन';

  @override
  String get padLiner => 'लाइनर';

  @override
  String get padDay => 'दिन वाला';

  @override
  String get padNight => 'रात वाला';

  @override
  String get padPants => 'पीरियड अंडरवियर';

  @override
  String get tamponMini => 'मिनी';

  @override
  String get tamponRegular => 'रेगुलर';

  @override
  String get tamponLarge => 'लार्ज';

  @override
  String get tamponSuper => 'सुपर';

  @override
  String get pad => 'सैनिटरी पैड';

  @override
  String get tampon => 'टैम्पॉन';

  @override
  String bleedingVolume(Object volume) {
    return 'मात्रा $volume';
  }

  @override
  String get volumeLow => 'कम';

  @override
  String get volumeMedium => 'मध्यम';

  @override
  String get volumeHigh => 'अधिक';

  @override
  String get preview => 'पूर्वावलोकन';

  @override
  String get done => 'हो गया';

  @override
  String get submitFeedback => 'प्रतिक्रिया भेजें';

  @override
  String get deleteAccount => 'खाता हटाएँ';

  @override
  String get deleteAccountDescription =>
      'खाता हटाते ही आप तुरंत साइन आउट हो जाएँगी। उसी ईमेल से दोबारा पंजीकरण करने पर नया खाता बनेगा और मौजूदा डेटा वापस नहीं आएगा।';

  @override
  String get confirmCurrentEmail =>
      'हटाने की पुष्टि के लिए अपना मौजूदा ईमेल दर्ज करें:';

  @override
  String get confirmEmail => 'ईमेल की पुष्टि करें';

  @override
  String get deletingAccountState =>
      'आपका खाता हटाया जा रहा है और मौजूदा सत्र साफ़ किया जा रहा है...';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get deleting => 'हटाया जा रहा है...';

  @override
  String get confirmDelete => 'हटाने की पुष्टि करें';

  @override
  String get confirmDeleteEmailError =>
      'हटाने की पुष्टि के लिए वर्तमान साइन-इन ईमेल दर्ज करें';

  @override
  String get accountDeleted =>
      'खाता हटा दिया गया। दोबारा पंजीकरण करने पर नया खाता बनेगा।';

  @override
  String get guestBanner =>
      'अतिथि मोड: ज्ञानकोश उपलब्ध है, लेकिन ट्रैकिंग और विश्लेषण के लिए साइन इन ज़रूरी है।';

  @override
  String get goToLogin => 'साइन इन करें';

  @override
  String get continueAfterLogin => 'साइन इन करके जारी रखें';

  @override
  String get loginRequired => 'इस सुविधा के लिए साइन इन करें।';

  @override
  String get loginBenefitDescription =>
      'रोज़ाना रिकॉर्ड सहेजने, विश्लेषण देखने और डिवाइसों के बीच डेटा सिंक करने के लिए साइन इन करें।';

  @override
  String get loginBenefitRecords => 'आपके रिकॉर्ड सुरक्षित रहें';

  @override
  String get loginBenefitAnalysis => 'चक्र विश्लेषण अपने-आप बने';

  @override
  String get loginBenefitSync => 'सभी डिवाइसों पर सिंक';

  @override
  String get browseFirst => 'पहले देखें';

  @override
  String get language => 'भाषा';

  @override
  String get languageSystem => 'सिस्टम';

  @override
  String get languageZh => 'चीनी';

  @override
  String get languageEn => 'अंग्रेज़ी';

  @override
  String get apiBaseUrl => 'API बेस URL';

  @override
  String get copyTokenHint =>
      'Flutter क्लाइंट Bearer टोकन प्रमाणीकरण इस्तेमाल करता है, कुकीज़ पर निर्भर नहीं है।';

  @override
  String get loggedOut => 'साइन आउट हो गया';

  @override
  String get onboardingTitle => 'शुरुआती सेटअप';

  @override
  String get onboardingSubtitle =>
      'रिपॉज़िटरी में शुरुआती सेटअप के पूरे API पहले से हैं। Flutter पहले एक अस्थायी पेज रखता है, फिर Taro फ़्लो अपना सकता है।';

  @override
  String get goToHome => 'होम पर जाएँ';

  @override
  String get unknown => 'तय नहीं';

  @override
  String get authenticated => 'साइन इन है';

  @override
  String get notAuthenticated => 'साइन आउट है';

  @override
  String get useTampon => 'टैम्पॉन मॉड्यूल चालू करें';

  @override
  String get refresh => 'रीफ़्रेश करें';

  @override
  String get loading => 'लोड हो रहा है...';

  @override
  String get retry => 'फिर से कोशिश करें';

  @override
  String get guestGateTitle => 'साइन इन ज़रूरी है';

  @override
  String get guestGateDescription =>
      'ज्ञानकोश सबके लिए खुला है। ट्रैकिंग, विश्लेषण और सेटिंग्स के लिए साइन इन ज़रूरी है।';

  @override
  String get backToEncyclopedia => 'ज्ञानकोश पर वापस जाएँ';

  @override
  String get feedbackTitle => 'प्रतिक्रिया';

  @override
  String get feedbackType => 'समस्या का प्रकार';

  @override
  String get feedbackBug => 'बग';

  @override
  String get feedbackExperience => 'उपयोग अनुभव';

  @override
  String get feedbackFeature => 'सुविधा का सुझाव';

  @override
  String get feedbackContent => 'सामग्री';

  @override
  String get feedbackOther => 'अन्य';

  @override
  String get feedbackSubmitted => 'भेज दिया गया';

  @override
  String get feedbackDraftRestored => 'पिछला ड्राफ़्ट बहाल किया गया';

  @override
  String get feedbackDraftHint => 'ड्राफ़्ट अपने-आप सहेजा जाता है';

  @override
  String feedbackDraftSaved(Object time) {
    return 'ड्राफ़्ट सहेजा गया $time';
  }

  @override
  String get feedbackDescription => 'विवरण';

  @override
  String get feedbackDescriptionHint =>
      'बताएँ कि आपने क्या किया, क्या अपेक्षा थी और क्या दिखा';

  @override
  String get feedbackSpecificHint =>
      'विस्तृत जानकारी से हमें जाँच में मदद मिलती है';

  @override
  String get feedbackMinimumHint => 'कम से कम 5 अक्षर दर्ज करें';

  @override
  String get feedbackContact => 'संपर्क (वैकल्पिक)';

  @override
  String get feedbackContactHint => 'ईमेल / WeChat / फ़ोन';

  @override
  String get submitting => 'भेजा जा रहा है...';

  @override
  String get cycleDetail => 'चक्र विवरण';

  @override
  String get cycleShareCopied => 'चक्र साझा करने का पथ कॉपी हो गया';

  @override
  String get cycleSummaryCopied => 'चक्र सारांश कॉपी हो गया';

  @override
  String get copyCycleSummary => 'चक्र सारांश कॉपी करें';

  @override
  String get explanationLinkCopied => 'व्याख्या लिंक कॉपी हो गया';

  @override
  String get dailyDetails => 'रोज़ाना विवरण';

  @override
  String get noBleedingDays => 'इस चक्र में रक्तस्राव का कोई दिन दर्ज नहीं है।';

  @override
  String get productSettlement => 'उत्पाद सारांश';

  @override
  String get cycleLoadFailed => 'चक्र विवरण लोड नहीं हो सका';

  @override
  String daysAndVolume(Object days, Object volume) {
    return '$days दिन · ${volume}mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'रंग $color · थक्के $clot · लक्षण $symptoms';
  }

  @override
  String get notRecorded => 'दर्ज नहीं';

  @override
  String get level => 'स्तर';

  @override
  String get distribution => 'वितरण';

  @override
  String get color => 'रंग';

  @override
  String get clot => 'थक्के';

  @override
  String get distributionAbnormal => 'वितरण में असामान्यता';

  @override
  String get colorAbnormal => 'रंग में असामान्यता';

  @override
  String get clotAbnormal => 'थक्कों में असामान्यता';

  @override
  String get trendStable => 'कुल रुझान स्थिर है';

  @override
  String summaryHighlights(Object highlights) {
    return 'मुख्य बातें: $highlights';
  }

  @override
  String get encyclopediaTitle => 'ज्ञानकोश';

  @override
  String get encyclopediaSubtitle => 'मात्रा, जोखिम और बदलावों को समझें।';

  @override
  String get encyclopediaNote => 'स्वास्थ्य नोट';

  @override
  String get encyclopediaHeroTitle => 'मासिक धर्म की मात्रा को स्पष्ट समझें';

  @override
  String get encyclopediaHeroBody =>
      'मात्रा को समझा और आँका जा सकता है। यह स्वास्थ्य का एक असली संकेत है।';

  @override
  String get copiedLink => 'लिंक कॉपी हो गया';

  @override
  String get collapse => 'समेटें';

  @override
  String get expand => 'विस्तार करें';

  @override
  String get keyPoints => 'मुख्य बिंदु';

  @override
  String get redFlags => 'चेतावनी संकेत';

  @override
  String get kbVitalTag => 'ट्रैकिंग';

  @override
  String get kbVitalTitle => 'मासिक धर्म एक महत्वपूर्ण स्वास्थ्य संकेत है';

  @override
  String get kbVitalLead =>
      'चक्र का समय, मात्रा, रंग, दर्द और रक्तस्राव का पैटर्न—सबमें संकेत छिपे होते हैं।';

  @override
  String get kbVitalBody1 =>
      'हर पीरियड को महीने की स्वास्थ्य झलक मानें, ताकि भारी रक्तस्राव, एनीमिया का जोखिम या लगातार दर्द जल्दी पहचाना जा सके।';

  @override
  String get kbVitalBody2 =>
      'नियमित रिकॉर्ड अस्पष्ट लक्षणों को तुलना-योग्य डेटा में बदलते हैं, जिस पर आप डॉक्टर से बात कर सकती हैं।';

  @override
  String get kbVitalBullet1 =>
      'बदलावों को ट्रैक करें, ताकि उन्हें साफ़ देख सकें, बिना चिंता के';

  @override
  String get kbVitalBullet2 =>
      'एक असामान्य दिन से ज़्यादा पैटर्न मायने रखता है';

  @override
  String get kbVitalBullet3 => 'स्पष्ट विवरण बेहतर निर्णय में मदद करते हैं';

  @override
  String get kbNormalTag => 'बुनियादी बातें';

  @override
  String get kbNormalTitle => 'सामान्य दायरा जानें ताकि बदलाव पहचान सकें';

  @override
  String get kbNormalLead => 'पीरियड सिर्फ़ आने या न आने की बात नहीं है।';

  @override
  String get kbNormalBody =>
      'समय, अवधि, मात्रा, थक्के, रंग और दर्द—सबको साथ देखें। अचानक बदलाव पर ध्यान देना चाहिए।';

  @override
  String get kbNormalBullet1 =>
      '21-35 दिन का चक्र आम है; आपका अपना पैटर्न ज़्यादा मायने रखता है';

  @override
  String get kbNormalBullet2 =>
      'पीरियड आमतौर पर 3-7 दिन चलता है; 8 दिन से ज़्यादा रक्तस्राव लंबा माना जाता है और ध्यान देने की ज़रूरत है';

  @override
  String get kbNormalBullet3 =>
      'हर चक्र में 20-80mL आम है; इससे बहुत ज़्यादा होना जोखिम का संकेत हो सकता है';

  @override
  String get kbNormalBullet4 =>
      'बार-बार बड़े थक्के, थकान, चक्कर या रात में लीक होना दर्ज करने लायक है';

  @override
  String get kbRiskTag => 'जोखिम';

  @override
  String get kbRiskTitle =>
      'भारी रक्तस्राव को अक्सर नज़रअंदाज़ कर दिया जाता है';

  @override
  String get kbRiskLead =>
      'ज़्यादा प्रवाह बेहतर स्वास्थ्य की निशानी नहीं है और इसे अनदेखा नहीं करना चाहिए।';

  @override
  String get kbRiskBody =>
      'अगर उत्पाद बार-बार बदलने पड़ें, नींद या काम में बाधा आए, या थकान और चक्कर महसूस हों तो ध्यान दें।';

  @override
  String get kbRiskFlag1 => 'कई घंटों तक हर घंटे पैड या टैम्पॉन पूरा भीग जाना';

  @override
  String get kbRiskFlag2 =>
      'रात में उत्पाद बदलना पड़े या कई उत्पाद एक साथ इस्तेमाल करने पड़ें';

  @override
  String get kbRiskFlag3 =>
      '7 दिन से ज़्यादा रक्तस्राव जो रोज़मर्रा की ज़िंदगी में बाधा डाले';

  @override
  String get kbRiskFlag4 => 'थकान, चक्कर, धड़कन तेज़ होना या साँस फूलना';

  @override
  String get kbTrackTag => 'चेकलिस्ट';

  @override
  String get kbTrackTitle => '6 उपयोगी पहलुओं को ट्रैक करें';

  @override
  String get kbTrackLead => 'थोड़े लेकिन नियमित रिकॉर्ड काफ़ी हैं।';

  @override
  String get kbTrackBody =>
      'ये पहलू रुझान विश्लेषण और जोखिम संकेतों में मदद करते हैं।';

  @override
  String get kbTrackBullet1 => 'शुरुआत की तारीख, समाप्ति की तारीख और अवधि';

  @override
  String get kbTrackBullet2 => 'रोज़ की मात्रा या उत्पाद बदलने की आवृत्ति';

  @override
  String get kbTrackBullet3 => 'रंग और थक्के';

  @override
  String get kbTrackBullet4 => 'दर्द का स्तर और दवा का उपयोग';

  @override
  String get kbTrackBullet5 => 'पीरियड के बाहर रक्तस्राव';

  @override
  String get kbTrackBullet6 => 'ऊर्जा और नींद में बदलाव';

  @override
  String get homeSubtitleActive =>
      'रोज़ ट्रैक करें। ड्राफ़्ट अपने-आप सहेजे जाते हैं।';

  @override
  String get firstDayGuide =>
      'आपकी सबसे हाल की शुरुआती तारीख पर पहुँच गए हैं। पहले इस दिन को दर्ज करें।';

  @override
  String get earliestDateReached => 'सबसे शुरुआती तारीख आ गई';

  @override
  String get todayReached => 'आप पहले से आज पर हैं';

  @override
  String deletedEvent(Object target) {
    return '$target हटाया गया';
  }

  @override
  String get undo => 'पूर्ववत करें';

  @override
  String get editEvent => 'घटना संपादित करें';

  @override
  String get padType => 'पैड का प्रकार';

  @override
  String get tamponModel => 'टैम्पॉन मॉडल';

  @override
  String get clotType => 'थक्के का प्रकार';

  @override
  String get smallClot => 'छोटा थक्का';

  @override
  String get largeClot => 'बड़ा थक्का';

  @override
  String get delete => 'हटाएँ';

  @override
  String get saveChanges => 'बदलाव सहेजें';

  @override
  String get recordSaved => 'रिकॉर्ड सहेजा गया';

  @override
  String get recordSaveFailedDraftKept =>
      'भेजा नहीं जा सका। बदलाव आपके स्थानीय ड्राफ़्ट में सुरक्षित हैं।';

  @override
  String get recentDays => 'पिछले 14 दिन';

  @override
  String get dateStripHint =>
      'तारीख बदलने के लिए टैप करें। बिंदु रंग दिखाते हैं, संख्याएँ मात्रा।';

  @override
  String get previousDay => 'पिछला दिन';

  @override
  String get nextDay => 'अगला दिन';

  @override
  String get today => 'आज';

  @override
  String get switching => 'बदल रहा है';

  @override
  String get todayLimit => 'आज तक पहुँच गए';

  @override
  String get markColorAndClots => 'रंग और थक्के दर्ज करें';

  @override
  String get colorAndSymptoms => 'रंग और लक्षण';

  @override
  String get addSmallClot => '+ छोटा थक्का';

  @override
  String get addLargeClot => '+ बड़ा थक्का';

  @override
  String get recordedItems => 'दर्ज आइटम';

  @override
  String get todayRecords => 'आज के रिकॉर्ड';

  @override
  String get noRecordsToday => 'आज अभी कोई रिकॉर्ड नहीं है।';

  @override
  String get saveRecord => 'रिकॉर्ड सहेजें';

  @override
  String get synced => 'सिंक हो गया';

  @override
  String symptomEvent(Object name) {
    return 'लक्षण · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'पैड · $type · ${volume}mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'टैम्पॉन · $model · ${volume}mL';
  }

  @override
  String quotedEvent(Object name) {
    return '\"$name\"';
  }

  @override
  String get symptom => 'लक्षण';

  @override
  String get padRecord => 'पैड रिकॉर्ड';

  @override
  String get tamponRecord => 'टैम्पॉन रिकॉर्ड';

  @override
  String get colorPink => 'गुलाबी';

  @override
  String get colorRed => 'लाल';

  @override
  String get colorRust => 'जंग जैसा लाल';

  @override
  String get colorDark => 'गहरा लाल';

  @override
  String get colorBrown => 'भूरा';

  @override
  String get draftPending => 'ड्राफ़्ट बाकी है';

  @override
  String todayTotal(Object volume) {
    return 'आज का कुल ${volume}mL';
  }

  @override
  String get realtimeVolumeHidden => 'रीयल-टाइम मात्रा छिपी है';

  @override
  String get clotEstimate => 'थक्के का अनुमान';

  @override
  String get syncing => 'सिंक हो रहा है';

  @override
  String draftSavedAt(Object time) {
    return 'ड्राफ़्ट सहेजा गया $time';
  }

  @override
  String syncedAt(Object time) {
    return 'सिंक हुआ $time';
  }

  @override
  String get cloudRecord => 'क्लाउड रिकॉर्ड';

  @override
  String get quickInput => 'जल्दी जोड़ें';

  @override
  String get additionalInput => 'और जोड़ें';

  @override
  String get precisionInputHint => 'सटीक mL मान चुनने के लिए खींचें।';

  @override
  String get quickInputHint => 'जल्दी जोड़ने के लिए कोई प्रीसेट टैप करें।';

  @override
  String addVolume(Object volume) {
    return '${volume}mL जोड़ें';
  }

  @override
  String get tapToAdd => 'जोड़ने के लिए टैप करें';

  @override
  String get reviewBeforeSubmit => 'भेजने से पहले जाँच लें';

  @override
  String get submitAndStart => 'भेजें और ट्रैकिंग शुरू करें';

  @override
  String completedProgress(Object current, Object total) {
    return 'पूरा $current/$total';
  }

  @override
  String get previousQuestion => 'पिछला';

  @override
  String get skip => 'छोड़ें';

  @override
  String get nextQuestion => 'अगला';

  @override
  String get submittingShort => 'भेजा जा रहा है';

  @override
  String get searchAndSelect => 'खोजें और चुनें';

  @override
  String get uncertain => 'पक्का नहीं';

  @override
  String get uncertainOrForgot => 'पक्का नहीं / याद नहीं';

  @override
  String get preferNotToSay => 'बताना नहीं चाहती';

  @override
  String get selectDate => 'तारीख चुनें';

  @override
  String get exactDate => 'सटीक तारीख';

  @override
  String get yearMonthOnly => 'सिर्फ़ साल और महीना';

  @override
  String get year => 'साल';

  @override
  String get month => 'महीना';

  @override
  String get analysisSubtitleActive => 'जोखिम और चक्र में बदलाव देखें।';

  @override
  String loadFailedWithError(Object error) {
    return 'लोड नहीं हो सका: $error';
  }

  @override
  String get priorityRisks => 'प्राथमिक जोखिम';

  @override
  String get allCycles => 'सभी चक्र';

  @override
  String get cycles => 'चक्र';

  @override
  String get noCycles => 'विश्लेषण के लिए अभी कोई चक्र नहीं है।';

  @override
  String get moreCycles => 'और चक्र';

  @override
  String get riskLinkCopied => 'संदर्भ लिंक कॉपी हो गया';

  @override
  String get sharing => 'साझा किया जा रहा है...';

  @override
  String get share => 'साझा करें';

  @override
  String get scoreUnit => 'अंक';

  @override
  String get regularity => 'नियमितता';

  @override
  String get recentCycle => 'हाल का चक्र';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · $days दिन · ${volume}mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · $days दिन का अंतराल';
  }

  @override
  String get sourceAcogVital =>
      'ACOG: मासिक चक्र एक महत्वपूर्ण स्वास्थ्य संकेत';

  @override
  String get sourceMayoCycle => 'Mayo Clinic: मासिक चक्र की बुनियादी बातें';

  @override
  String get sourceCdcHeavy => 'CDC: भारी मासिक रक्तस्राव';

  @override
  String get sourceNhsHeavy => 'NHS: भारी पीरियड्स';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic: भारी मासिक रक्तस्राव';

  @override
  String get sourceWhoEndometriosis => 'WHO: एंडोमेट्रियोसिस';

  @override
  String get ritualRecordSavedTitle => 'दर्ज हो गया';

  @override
  String get ritualRecordSavedBody =>
      'आज का शरीर डेटा सुरक्षित रूप से सहेजा गया।';

  @override
  String get ritualFirstRecordTitle => 'आपका पहला रिकॉर्ड';

  @override
  String get ritualFirstRecordBody =>
      'यहीं से आपके शरीर का डेटा शुरू होता है। जारी रखें, पैटर्न सामने आने लगेंगे।';

  @override
  String get ritualOnboardingTitle => 'आपकी शरीर प्रोफ़ाइल तैयार है';

  @override
  String get ritualOnboardingBody =>
      'अब से हर एंट्री आपको खुद को थोड़ा और बेहतर समझने में मदद करेगी।';

  @override
  String get suggestEntry => 'कोई सुझाव दें';

  @override
  String get suggestBody =>
      'कुछ ठीक नहीं लग रहा, या कोई फ़ीचर चाहिए? हमारी टीम हर संदेश पढ़ती है।';

  @override
  String get suggestHint =>
      'अपना विचार या जिस समस्या का सामना किया, उसे लिखें…';

  @override
  String get suggestSend => 'भेजें';

  @override
  String get suggestThanks =>
      'आपका सुझाव टीम तक पहुँच गया। हम हर सुझाव पढ़ते हैं।';

  @override
  String get suggestFailed => 'भेजा नहीं जा सका। कृपया फिर से कोशिश करें।';
}
