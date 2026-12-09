// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline =>
      'Mag-sign in gamit ang email, tapusin ang onboarding, at magtala araw-araw.';

  @override
  String get connecting => 'Kumokonekta...';

  @override
  String get continueAction => 'Magpatuloy';

  @override
  String get login => 'Mag-sign in';

  @override
  String get logout => 'Mag-sign out';

  @override
  String get email => 'Email';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'Ipadala ang code';

  @override
  String get verificationCode => 'Verification code';

  @override
  String get verifyAndLogin => 'I-verify at mag-sign in';

  @override
  String get resendCode => 'Ipadala ulit';

  @override
  String get verifyEmail => 'I-verify ang email';

  @override
  String get enterEmail => 'Ilagay ang email';

  @override
  String get editEmail => 'I-edit';

  @override
  String get clearEmail => 'Burahin ang email';

  @override
  String get enterCode => 'Ilagay ang verification code';

  @override
  String get codePlaceholder => 'Ilagay ang 6-digit na code';

  @override
  String get pasteCode => 'I-paste ang code';

  @override
  String get resendAvailable => 'Puwede mo nang ipadala ulit ang code';

  @override
  String resendCountdown(int seconds) {
    return 'Ipadala ulit sa loob ng ${seconds}s';
  }

  @override
  String get devCode => 'Development verification code';

  @override
  String get codeCopied => 'Nakopya ang verification code';

  @override
  String get copyCode => 'Kopyahin ang code';

  @override
  String get fillAndLogin => 'Ilagay at mag-sign in';

  @override
  String get browseEncyclopedia => 'Tingnan ang encyclopedia';

  @override
  String get codeResent => 'Naipadala na ang bagong verification code';

  @override
  String get clipboardCodeMissing => 'Walang 6-digit na code sa clipboard';

  @override
  String get emailCodeLogin => 'Mag-sign in gamit ang email code';

  @override
  String get codeSentDescription =>
      'May 6-digit na verification code na ipinadala sa email mo.';

  @override
  String get verificationStep => 'I-verify';

  @override
  String get sendCodeFailed =>
      'Hindi maipadala ang verification code. Pakisubukan ulit.';

  @override
  String get invalidOrExpiredCode => 'Mali o expired na ang verification code.';

  @override
  String get loginFailed => 'Hindi makapag-sign in. Pakisubukan ulit.';

  @override
  String get unexpectedError => 'May nangyaring mali. Pakisubukan ulit.';

  @override
  String get codeSentHint => 'May code na ipinadala sa email na ito.';

  @override
  String get marketingHint => 'Hindi kami nagpapadala ng marketing email.';

  @override
  String get invalidEmail => 'Maglagay ng valid na email address.';

  @override
  String get invalidCode => 'Ilagay ang 6-digit na code.';

  @override
  String get loadFailed => 'Hindi ma-load. Pakisubukan ulit.';

  @override
  String get homeTab => 'Araw-araw';

  @override
  String get analysisTab => 'Analysis';

  @override
  String get encyclopediaTab => 'Encyclopedia';

  @override
  String get settingsTab => 'Settings';

  @override
  String get homeTitle => 'Araw-araw na Tala';

  @override
  String get homeSubtitle =>
      'Pinapanatili ang magaan na card layout at malambot na background mula sa Taro app.';

  @override
  String get openOnboarding => 'Ituloy ang questionnaire';

  @override
  String get viewAnalysis => 'Tingnan ang analysis';

  @override
  String get todaySummary => 'Ngayon';

  @override
  String get signedInAs => 'Naka-sign in bilang';

  @override
  String get analysisTitle => 'Analysis';

  @override
  String get analysisSubtitle =>
      'Pinagsasama-sama ang mga tala bilang cycle, kasama ang trend at mga paalala sa panganib.';

  @override
  String get startAnalysis => 'Simulan ang analysis';

  @override
  String get healthScore => 'Health score';

  @override
  String get cycleCount => 'Bilang ng cycle';

  @override
  String get trend => 'Trend';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSubtitle =>
      'Account, privacy, at mga preference sa pagtatala.';

  @override
  String get signedInAccount => 'Naka-sign in na account';

  @override
  String get accountSection => 'Account';

  @override
  String get privacyLanguageSection => 'Privacy at wika';

  @override
  String get recordDisplaySection => 'Display ng tala';

  @override
  String get supportFeedbackSection => 'Suporta at feedback';

  @override
  String get nickname => 'Palayaw';

  @override
  String get nicknameSaved => 'Na-save ang palayaw';

  @override
  String get saving => 'Sine-save...';

  @override
  String get saveNickname => 'I-save ang palayaw';

  @override
  String get tamponHabit => 'Gumagamit ako ng tampon';

  @override
  String get tamponHabitHint =>
      'Naka-sync sa account mo at kinokontrol kung lalabas ang pagtatala ng tampon sa home page';

  @override
  String get showTamponRecords => 'Ipakita ang tala ng tampon';

  @override
  String get hideTamponRecords => 'Itago ang tala ng tampon';

  @override
  String researchConsent(Object status) {
    return 'Pahintulot sa research: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'Status ng pahintulot sa research: $status';
  }

  @override
  String get consentAgreed => 'Pumayag';

  @override
  String get consentDeclined => 'Hindi pumayag';

  @override
  String get consentNotSet => 'Hindi pa nasasagot';

  @override
  String get consentUnavailable => 'Hindi available';

  @override
  String get editResearchConsent => 'Baguhin ang pahintulot sa research';

  @override
  String get savingPreferences => 'Sine-save ang preferences...';

  @override
  String get preferencesSaveFailed =>
      'Hindi ma-save. Ibinalik ang dating settings.';

  @override
  String get displaySettingsSaved => 'Na-save ang display settings';

  @override
  String get inputModeSaved => 'Na-save ang paraan ng input';

  @override
  String get showPadModule => 'Ipakita ang module ng napkin';

  @override
  String get showPadModuleHint =>
      'Sa display lang ng home page may epekto, hindi sa mga na-save na tala';

  @override
  String get showRealtimeBleeding => 'Ipakita ang real-time na dami ng dugo';

  @override
  String get showRealtimeBleedingHint =>
      'Itinatago lang ang summary, walang epekto sa mga tala o analysis';

  @override
  String get inputMode => 'Input mode';

  @override
  String get inputModeHint =>
      'Gumagamit ng slider ang precision mode para itakda ang dami ng dugo. Gumagamit naman ng mga button na tina-tap ang quick mode.';

  @override
  String get padPrecisionMode => 'Precision mode ng napkin';

  @override
  String get tamponPrecisionMode => 'Precision mode ng tampon';

  @override
  String get dragSliderInput => 'I-drag ang slider para magtala';

  @override
  String get quickButtonInput => 'I-tap ang button para mabilis na magdagdag';

  @override
  String get padPrecisionPreview => 'Preview ng precision mode ng napkin';

  @override
  String get tamponPrecisionPreview => 'Preview ng precision mode ng tampon';

  @override
  String get previewSpecifications => 'Tingnan ang specs at preview ng dami';

  @override
  String get previewTamponHeight =>
      'Tingnan ang size at preview ng taas ng pagkababad';

  @override
  String get previewEnabledEffect => 'I-preview ang naka-enable na mode';

  @override
  String get padPreviewTitle => 'Napkin · Preview ng precision mode';

  @override
  String get tamponPreviewTitle => 'Tampon · Preview ng precision mode';

  @override
  String get precisionEnabledCaption =>
      'Naka-on ang precision input. Parehong specs at slider controls ang ginagamit sa home page.';

  @override
  String get tamponPrecisionEnabledCaption =>
      'Naka-on ang precision input. Nagbabago ang taas ng pagkababad ayon sa dami ng dugo.';

  @override
  String get quickModeCaption =>
      'Quick mode ang naka-on. I-enable ang precision mode para gamitin ang slider sa home page.';

  @override
  String get padUnit => 'mL / napkin';

  @override
  String get tamponUnit => 'mL / tampon';

  @override
  String get padLiner => 'Panty liner';

  @override
  String get padDay => 'Pang-araw';

  @override
  String get padNight => 'Pang-gabi';

  @override
  String get padPants => 'Period underwear';

  @override
  String get tamponMini => 'Mini';

  @override
  String get tamponRegular => 'Regular';

  @override
  String get tamponLarge => 'Large';

  @override
  String get tamponSuper => 'Super';

  @override
  String get pad => 'Napkin';

  @override
  String get tampon => 'Tampon';

  @override
  String bleedingVolume(Object volume) {
    return 'Dami $volume';
  }

  @override
  String get volumeLow => 'Kaunti';

  @override
  String get volumeMedium => 'Katamtaman';

  @override
  String get volumeHigh => 'Marami';

  @override
  String get preview => 'Preview';

  @override
  String get done => 'Tapos na';

  @override
  String get submitFeedback => 'Magpadala ng feedback';

  @override
  String get deleteAccount => 'I-delete ang account';

  @override
  String get deleteAccountDescription =>
      'Kapag na-delete ang account mo, agad kang masa-sign out. Kapag nag-register ka ulit gamit ang parehong email, bagong account ang magagawa at hindi na maibabalik ang kasalukuyang data.';

  @override
  String get confirmCurrentEmail =>
      'Ilagay ang kasalukuyang email mo para kumpirmahin ang pag-delete:';

  @override
  String get confirmEmail => 'Kumpirmahin ang email';

  @override
  String get deletingAccountState =>
      'Dine-delete ang account at nililinis ang kasalukuyang session...';

  @override
  String get cancel => 'Kanselahin';

  @override
  String get deleting => 'Dine-delete...';

  @override
  String get confirmDelete => 'Kumpirmahin ang pag-delete';

  @override
  String get confirmDeleteEmailError =>
      'Ilagay ang email na naka-sign in para kumpirmahin ang pag-delete';

  @override
  String get accountDeleted =>
      'Na-delete ang account. Bagong account ang magagawa kapag nag-register ulit.';

  @override
  String get guestBanner =>
      'Guest mode: puwedeng basahin ang encyclopedia, pero kailangang mag-sign in para sa pagtatala at analysis.';

  @override
  String get goToLogin => 'Mag-sign in';

  @override
  String get continueAfterLogin => 'Magpatuloy pagkatapos mag-sign in';

  @override
  String get loginRequired => 'Mag-sign in para magamit ang feature na ito.';

  @override
  String get loginBenefitDescription =>
      'Mag-sign in para ma-save ang araw-araw na tala, makita ang analysis, at ma-sync ang data sa iba\'t ibang device.';

  @override
  String get loginBenefitRecords => 'Ligtas na naka-save ang mga tala mo';

  @override
  String get loginBenefitAnalysis => 'Awtomatikong gumagawa ng cycle analysis';

  @override
  String get loginBenefitSync => 'Naka-sync sa iba\'t ibang device';

  @override
  String get browseFirst => 'Tumingin muna';

  @override
  String get language => 'Wika';

  @override
  String get languageSystem => 'Sundin ang system';

  @override
  String get languageZh => 'Chinese';

  @override
  String get languageEn => 'English';

  @override
  String get apiBaseUrl => 'API base URL';

  @override
  String get copyTokenHint =>
      'Gumagamit ang Flutter client ng Bearer token auth at hindi umaasa sa cookies.';

  @override
  String get loggedOut => 'Naka-sign out na';

  @override
  String get onboardingTitle => 'Onboarding';

  @override
  String get onboardingSubtitle =>
      'Kumpleto na ang onboarding APIs sa repository. Placeholder page muna ang nasa Flutter, at puwedeng sundan ang Taro flow pagkatapos.';

  @override
  String get goToHome => 'Pumunta sa home';

  @override
  String get unknown => 'Hindi pa nasasagot';

  @override
  String get authenticated => 'Naka-sign in';

  @override
  String get notAuthenticated => 'Hindi naka-sign in';

  @override
  String get useTampon => 'I-enable ang module ng tampon';

  @override
  String get refresh => 'I-refresh';

  @override
  String get loading => 'Naglo-load...';

  @override
  String get retry => 'Subukan ulit';

  @override
  String get guestGateTitle => 'Kailangang mag-sign in';

  @override
  String get guestGateDescription =>
      'Bukas sa lahat ang encyclopedia. Kailangang mag-sign in para sa pagtatala, analysis, at settings.';

  @override
  String get backToEncyclopedia => 'Bumalik sa encyclopedia';

  @override
  String get feedbackTitle => 'Feedback';

  @override
  String get feedbackType => 'Uri ng isyu';

  @override
  String get feedbackBug => 'Bug';

  @override
  String get feedbackExperience => 'Usability';

  @override
  String get feedbackFeature => 'Mungkahing feature';

  @override
  String get feedbackContent => 'Content';

  @override
  String get feedbackOther => 'Iba pa';

  @override
  String get feedbackSubmitted => 'Naipadala na';

  @override
  String get feedbackDraftRestored => 'Naibalik ang dating draft';

  @override
  String get feedbackDraftHint => 'Awtomatikong nase-save ang draft';

  @override
  String feedbackDraftSaved(Object time) {
    return 'Na-save ang draft $time';
  }

  @override
  String get feedbackDescription => 'Paglalarawan';

  @override
  String get feedbackDescriptionHint =>
      'Ilarawan ang ginawa mo, ang inaasahan mo, at ang nangyari';

  @override
  String get feedbackSpecificHint =>
      'Mas madali naming maiimbestigahan kung detalyado';

  @override
  String get feedbackMinimumHint => 'Maglagay ng kahit 5 character';

  @override
  String get feedbackContact => 'Contact (opsyonal)';

  @override
  String get feedbackContactHint => 'Email / Messenger / telepono';

  @override
  String get submitting => 'Ipinapadala...';

  @override
  String get cycleDetail => 'Detalye ng cycle';

  @override
  String get cycleShareCopied => 'Nakopya ang share link ng cycle';

  @override
  String get cycleSummaryCopied => 'Nakopya ang buod ng cycle';

  @override
  String get copyCycleSummary => 'Kopyahin ang buod ng cycle';

  @override
  String get explanationLinkCopied => 'Nakopya ang link ng paliwanag';

  @override
  String get dailyDetails => 'Detalye bawat araw';

  @override
  String get noBleedingDays =>
      'Walang naitalang araw ng pagdurugo para sa cycle na ito.';

  @override
  String get productSettlement => 'Buod ng produkto';

  @override
  String get cycleLoadFailed => 'Hindi ma-load ang detalye ng cycle';

  @override
  String daysAndVolume(Object days, Object volume) {
    return '$days araw · ${volume}mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'Kulay $color · buo-buong dugo $clot · sintomas $symptoms';
  }

  @override
  String get notRecorded => 'Hindi naitala';

  @override
  String get level => 'Antas';

  @override
  String get distribution => 'Distribusyon';

  @override
  String get color => 'Kulay';

  @override
  String get clot => 'Buo-buong dugo';

  @override
  String get distributionAbnormal => 'May napansin sa distribusyon';

  @override
  String get colorAbnormal => 'May napansin sa kulay';

  @override
  String get clotAbnormal => 'May napansin sa buo-buong dugo';

  @override
  String get trendStable => 'Stable ang kabuuang trend';

  @override
  String summaryHighlights(Object highlights) {
    return 'Highlights: $highlights';
  }

  @override
  String get encyclopediaTitle => 'Encyclopedia';

  @override
  String get encyclopediaSubtitle =>
      'Unawain ang dami, panganib, at mga pagbabago.';

  @override
  String get encyclopediaNote => 'HEALTH NOTE';

  @override
  String get encyclopediaHeroTitle => 'Gawing malinaw ang dami ng regla';

  @override
  String get encyclopediaHeroBody =>
      'Nauunawaan at natataya ang dami ng regla. Isa itong tunay na senyales ng kalusugan.';

  @override
  String get copiedLink => 'Nakopya ang link';

  @override
  String get collapse => 'Itago';

  @override
  String get expand => 'Palawakin';

  @override
  String get keyPoints => 'Mahahalagang punto';

  @override
  String get redFlags => 'Mga babalang senyales';

  @override
  String get kbVitalTag => 'Pagtatala';

  @override
  String get kbVitalTitle => 'Ang regla ay isang vital sign';

  @override
  String get kbVitalLead =>
      'May dalang senyales ang timing ng cycle, dami, kulay, sakit, at pattern ng pagdurugo.';

  @override
  String get kbVitalBody1 =>
      'Ituring ang bawat regla na buwanang snapshot ng kalusugan para mas maagang mapansin ang sobrang pagdurugo, panganib ng anemia, o tuloy-tuloy na pananakit.';

  @override
  String get kbVitalBody2 =>
      'Ginagawang maihahambing na data ng tuloy-tuloy na pagtatala ang malalabong sintomas, na puwede mong pag-usapan kasama ang doktor.';

  @override
  String get kbVitalBullet1 =>
      'Itala ang mga pagbabago para makita nang malinaw, nang walang pag-aalala';

  @override
  String get kbVitalBullet2 =>
      'Mas mahalaga ang pattern kaysa sa isang kakaibang araw';

  @override
  String get kbVitalBullet3 =>
      'Nakakatulong ang malinaw na paglalarawan sa mas mabuting desisyon';

  @override
  String get kbNormalTag => 'Basics';

  @override
  String get kbNormalTitle =>
      'Alamin ang karaniwang range para mapansin ang pagbabago';

  @override
  String get kbNormalLead =>
      'Hindi lang kung dumating ba ang regla ang mahalaga.';

  @override
  String get kbNormalBody =>
      'Tingnan nang sabay ang timing, tagal, dami, buo-buong dugo, kulay, at sakit. Dapat bigyang-pansin ang biglaang pagbabago.';

  @override
  String get kbNormalBullet1 =>
      'Karaniwan ang cycle na 21-35 araw; ang sarili mong pattern ang mahalaga';

  @override
  String get kbNormalBullet2 =>
      'Kadalasang 3-7 araw ang regla; ang pagdurugo nang higit sa 8 araw ay matagal at kailangang bantayan';

  @override
  String get kbNormalBullet3 =>
      'Karaniwan ang 20-80mL bawat cycle; ang mas marami nang husto ay posibleng senyales ng panganib';

  @override
  String get kbNormalBullet4 =>
      'Dapat itala ang madalas na malalaking buo-buong dugo, pagod, pagkahilo, o pagtagas sa gabi';

  @override
  String get kbRiskTag => 'Panganib';

  @override
  String get kbRiskTitle => 'Madaling hindi mapansin ang sobrang pagdurugo';

  @override
  String get kbRiskLead =>
      'Hindi senyales ng mas malusog na katawan ang malakas na regla, at hindi ito dapat balewalain.';

  @override
  String get kbRiskBody =>
      'Bantayan kung kailangang madalas magpalit ng produkto, naaabala ang tulog o trabaho, o may pagod at pagkahilo.';

  @override
  String get kbRiskFlag1 =>
      'Napupuno ang napkin o tampon bawat oras sa loob ng ilang oras';

  @override
  String get kbRiskFlag2 =>
      'Kailangang magpalit sa gabi o gumamit ng sabay-sabay na produkto';

  @override
  String get kbRiskFlag3 =>
      'Pagdurugong lampas 7 araw na nakakaabala sa araw-araw na buhay';

  @override
  String get kbRiskFlag4 =>
      'Pagod, pagkahilo, palpitasyon, o hirap sa paghinga';

  @override
  String get kbTrackTag => 'Checklist';

  @override
  String get kbTrackTitle => 'Magtala ng 6 na kapaki-pakinabang na aspeto';

  @override
  String get kbTrackLead => 'Sapat na ang kaunti pero tuloy-tuloy na tala.';

  @override
  String get kbTrackBody =>
      'Nakakatulong ang mga aspetong ito sa trend analysis at mga paalala sa panganib.';

  @override
  String get kbTrackBullet1 => 'Petsa ng simula, petsa ng pagtatapos, at tagal';

  @override
  String get kbTrackBullet2 =>
      'Dami bawat araw o dalas ng pagpapalit ng produkto';

  @override
  String get kbTrackBullet3 => 'Kulay at buo-buong dugo';

  @override
  String get kbTrackBullet4 => 'Tindi ng sakit at paggamit ng gamot';

  @override
  String get kbTrackBullet5 => 'Pagdurugo sa labas ng regla';

  @override
  String get kbTrackBullet6 => 'Pagbabago sa enerhiya at tulog';

  @override
  String get homeSubtitleActive =>
      'Magtala araw-araw. Awtomatikong nase-save ang draft.';

  @override
  String get firstDayGuide =>
      'Pumunta sa pinakabago mong petsa ng simula. Itala muna ang araw na ito.';

  @override
  String get earliestDateReached => 'Nasa pinakaunang petsa na';

  @override
  String get todayReached => 'Nasa araw na ito na';

  @override
  String deletedEvent(Object target) {
    return 'Na-delete ang $target';
  }

  @override
  String get undo => 'I-undo';

  @override
  String get editEvent => 'I-edit ang tala';

  @override
  String get padType => 'Uri ng napkin';

  @override
  String get tamponModel => 'Size ng tampon';

  @override
  String get clotType => 'Uri ng buo-buong dugo';

  @override
  String get smallClot => 'Maliit na buo-buong dugo';

  @override
  String get largeClot => 'Malaking buo-buong dugo';

  @override
  String get delete => 'I-delete';

  @override
  String get saveChanges => 'I-save ang mga pagbabago';

  @override
  String get recordSaved => 'Na-save ang tala';

  @override
  String get recordSaveFailedDraftKept =>
      'Hindi maipadala. Nananatili ang mga pagbabago sa local draft mo.';

  @override
  String get recentDays => 'Huling 14 na araw';

  @override
  String get dateStripHint =>
      'I-tap ang petsa para lumipat. Kulay ang ipinapakita ng tuldok; dami ang ipinapakita ng numero.';

  @override
  String get previousDay => 'Nakaraang araw';

  @override
  String get nextDay => 'Susunod na araw';

  @override
  String get today => 'Ngayon';

  @override
  String get switching => 'Lumilipat';

  @override
  String get todayLimit => 'Nasa araw na ito na';

  @override
  String get markColorAndClots => 'Markahan ang kulay at buo-buong dugo';

  @override
  String get colorAndSymptoms => 'Kulay at sintomas';

  @override
  String get addSmallClot => '+ Maliit na buo-buong dugo';

  @override
  String get addLargeClot => '+ Malaking buo-buong dugo';

  @override
  String get recordedItems => 'Mga naitala';

  @override
  String get todayRecords => 'Mga tala ngayong araw';

  @override
  String get noRecordsToday => 'Wala pang tala ngayong araw.';

  @override
  String get saveRecord => 'I-save ang tala';

  @override
  String get synced => 'Naka-sync';

  @override
  String symptomEvent(Object name) {
    return 'Sintomas · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'Napkin · $type · ${volume}mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'Tampon · $model · ${volume}mL';
  }

  @override
  String quotedEvent(Object name) {
    return '\"$name\"';
  }

  @override
  String get symptom => 'Sintomas';

  @override
  String get padRecord => 'Tala ng napkin';

  @override
  String get tamponRecord => 'Tala ng tampon';

  @override
  String get colorPink => 'Pink';

  @override
  String get colorRed => 'Pula';

  @override
  String get colorRust => 'Kulay-kalawang';

  @override
  String get colorDark => 'Madilim na pula';

  @override
  String get colorBrown => 'Brown';

  @override
  String get draftPending => 'Hindi pa naipapadala ang draft';

  @override
  String todayTotal(Object volume) {
    return 'Kabuuan ngayon ${volume}mL';
  }

  @override
  String get realtimeVolumeHidden => 'Nakatago ang real-time na dami';

  @override
  String get clotEstimate => 'Tantiya ng buo-buong dugo';

  @override
  String get syncing => 'Nagsi-sync';

  @override
  String draftSavedAt(Object time) {
    return 'Na-save ang draft $time';
  }

  @override
  String syncedAt(Object time) {
    return 'Na-sync $time';
  }

  @override
  String get cloudRecord => 'Cloud record';

  @override
  String get quickInput => 'Mabilis na dagdag';

  @override
  String get additionalInput => 'Magdagdag pa';

  @override
  String get precisionInputHint => 'I-drag para pumili ng eksaktong mL.';

  @override
  String get quickInputHint => 'I-tap ang preset para mabilis na magdagdag.';

  @override
  String addVolume(Object volume) {
    return 'Magdagdag ng ${volume}mL';
  }

  @override
  String get tapToAdd => 'I-tap para magdagdag';

  @override
  String get reviewBeforeSubmit => 'Suriin bago ipadala';

  @override
  String get submitAndStart => 'Ipadala at simulan ang pagtatala';

  @override
  String completedProgress(Object current, Object total) {
    return 'Natapos $current/$total';
  }

  @override
  String get previousQuestion => 'Nakaraan';

  @override
  String get skip => 'Laktawan';

  @override
  String get nextQuestion => 'Susunod';

  @override
  String get submittingShort => 'Ipinapadala';

  @override
  String get searchAndSelect => 'Maghanap at pumili';

  @override
  String get uncertain => 'Hindi sigurado';

  @override
  String get uncertainOrForgot => 'Hindi sigurado / hindi maalala';

  @override
  String get preferNotToSay => 'Ayokong sabihin';

  @override
  String get selectDate => 'Pumili ng petsa';

  @override
  String get exactDate => 'Eksaktong petsa';

  @override
  String get yearMonthOnly => 'Taon at buwan lang';

  @override
  String get year => 'Taon';

  @override
  String get month => 'Buwan';

  @override
  String get analysisSubtitleActive =>
      'Suriin ang mga panganib at pagbabago sa cycle.';

  @override
  String loadFailedWithError(Object error) {
    return 'Hindi ma-load: $error';
  }

  @override
  String get priorityRisks => 'Pangunahing panganib';

  @override
  String get allCycles => 'Lahat ng cycle';

  @override
  String get cycles => 'Mga cycle';

  @override
  String get noCycles => 'Wala pang cycle na puwedeng i-analyze.';

  @override
  String get moreCycles => 'Iba pang cycle';

  @override
  String get riskLinkCopied => 'Nakopya ang reference link';

  @override
  String get sharing => 'Ibinabahagi...';

  @override
  String get share => 'Ibahagi';

  @override
  String get scoreUnit => 'pts';

  @override
  String get regularity => 'Regularidad';

  @override
  String get recentCycle => 'Pinakabagong cycle';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · $days araw · ${volume}mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · $days araw ang pagitan';
  }

  @override
  String get sourceAcogVital => 'ACOG: Ang menstrual cycle bilang vital sign';

  @override
  String get sourceMayoCycle => 'Mayo Clinic: Mga batayan ng menstrual cycle';

  @override
  String get sourceCdcHeavy => 'CDC: Malakas na pagdurugo sa regla';

  @override
  String get sourceNhsHeavy => 'NHS: Malakas na regla';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic: Malakas na pagdurugo sa regla';

  @override
  String get sourceWhoEndometriosis => 'WHO: Endometriosis';

  @override
  String get ritualRecordSavedTitle => 'Naitala na';

  @override
  String get ritualRecordSavedBody =>
      'Ligtas nang naka-save ang body data mo ngayong araw.';

  @override
  String get ritualFirstRecordTitle => 'Ang una mong tala';

  @override
  String get ritualFirstRecordBody =>
      'Dito nagsisimula ang body data mo. Ituloy lang, at unti-unting lalabas ang mga pattern.';

  @override
  String get ritualOnboardingTitle => 'Handa na ang body profile mo';

  @override
  String get ritualOnboardingBody =>
      'Mula ngayon, bawat tala ay tutulong sa iyong mas maunawaan ang sarili mo.';

  @override
  String get suggestEntry => 'Magmungkahi ng ideya';

  @override
  String get suggestBody =>
      'May hindi ba tama sa pakiramdam, o may feature kang gustong idagdag namin? Binabasa ng team ang bawat mensahe.';

  @override
  String get suggestHint =>
      'Ilarawan ang iyong ideya o ang problemang naranasan mo…';

  @override
  String get suggestSend => 'Ipadala';

  @override
  String get suggestThanks =>
      'Natanggap na ng team ang iyong mungkahi. Binabasa namin ang bawat isa.';

  @override
  String get suggestFailed => 'Hindi naipadala. Pakisubukang muli.';
}
