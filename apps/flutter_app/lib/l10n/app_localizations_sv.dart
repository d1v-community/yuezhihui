// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline =>
      'Inloggning via e-post, introduktion och daglig registrering.';

  @override
  String get connecting => 'Ansluter...';

  @override
  String get continueAction => 'Fortsätt';

  @override
  String get login => 'Logga in';

  @override
  String get logout => 'Logga ut';

  @override
  String get email => 'E-post';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'Skicka kod';

  @override
  String get verificationCode => 'Verifieringskod';

  @override
  String get verifyAndLogin => 'Verifiera och logga in';

  @override
  String get resendCode => 'Skicka igen';

  @override
  String get verifyEmail => 'Verifiera e-post';

  @override
  String get enterEmail => 'Ange e-post';

  @override
  String get editEmail => 'Ändra';

  @override
  String get clearEmail => 'Rensa e-post';

  @override
  String get enterCode => 'Ange verifieringskod';

  @override
  String get codePlaceholder => 'Ange den 6-siffriga koden';

  @override
  String get pasteCode => 'Klistra in kod';

  @override
  String get resendAvailable => 'Du kan skicka koden igen';

  @override
  String resendCountdown(int seconds) {
    return 'Skicka igen om $seconds s';
  }

  @override
  String get devCode => 'Verifieringskod (utveckling)';

  @override
  String get codeCopied => 'Verifieringskoden har kopierats';

  @override
  String get copyCode => 'Kopiera kod';

  @override
  String get fillAndLogin => 'Fyll i och logga in';

  @override
  String get browseEncyclopedia => 'Utforska kunskapsbanken';

  @override
  String get codeResent => 'En ny verifieringskod har skickats';

  @override
  String get clipboardCodeMissing => 'Urklipp innehåller ingen 6-siffrig kod';

  @override
  String get emailCodeLogin => 'Logga in med e-postkod';

  @override
  String get codeSentDescription =>
      'En 6-siffrig verifieringskod har skickats till din e-post.';

  @override
  String get verificationStep => 'Verifiera';

  @override
  String get sendCodeFailed =>
      'Det gick inte att skicka verifieringskoden. Försök igen.';

  @override
  String get invalidOrExpiredCode =>
      'Verifieringskoden är ogiltig eller har gått ut.';

  @override
  String get loginFailed => 'Det gick inte att logga in. Försök igen.';

  @override
  String get unexpectedError => 'Något gick fel. Försök igen.';

  @override
  String get codeSentHint => 'En kod har skickats till den här e-postadressen.';

  @override
  String get marketingHint => 'Vi skickar inga marknadsföringsmejl.';

  @override
  String get invalidEmail => 'Ange en giltig e-postadress.';

  @override
  String get invalidCode => 'Ange den 6-siffriga koden.';

  @override
  String get loadFailed => 'Det gick inte att läsa in. Försök igen.';

  @override
  String get homeTab => 'Idag';

  @override
  String get analysisTab => 'Analys';

  @override
  String get encyclopediaTab => 'Kunskap';

  @override
  String get settingsTab => 'Inställningar';

  @override
  String get homeTitle => 'Daglig registrering';

  @override
  String get homeSubtitle =>
      'Behåller den ljusa kortlayouten och mjuka bakgrunden från Taro-appen.';

  @override
  String get openOnboarding => 'Fortsätt introduktionen';

  @override
  String get viewAnalysis => 'Visa analys';

  @override
  String get todaySummary => 'Idag';

  @override
  String get signedInAs => 'Inloggad som';

  @override
  String get analysisTitle => 'Analys';

  @override
  String get analysisSubtitle =>
      'Registreringar grupperas i cykler med trender och risksignaler.';

  @override
  String get startAnalysis => 'Starta analys';

  @override
  String get healthScore => 'Hälsopoäng';

  @override
  String get cycleCount => 'Antal cykler';

  @override
  String get trend => 'Trend';

  @override
  String get settingsTitle => 'Inställningar';

  @override
  String get settingsSubtitle =>
      'Konto, integritet och registreringsinställningar.';

  @override
  String get signedInAccount => 'Inloggat konto';

  @override
  String get accountSection => 'Konto';

  @override
  String get privacyLanguageSection => 'Integritet och språk';

  @override
  String get recordDisplaySection => 'Visning';

  @override
  String get supportFeedbackSection => 'Hjälp och feedback';

  @override
  String get nickname => 'Smeknamn';

  @override
  String get nicknameSaved => 'Smeknamnet har sparats';

  @override
  String get saving => 'Sparar...';

  @override
  String get saveNickname => 'Spara smeknamn';

  @override
  String get tamponHabit => 'Jag använder tamponger';

  @override
  String get tamponHabitHint =>
      'Synkas med ditt konto och styr om tamponger visas på startsidan';

  @override
  String get showTamponRecords => 'Visa tamponger';

  @override
  String get hideTamponRecords => 'Dölj tamponger';

  @override
  String researchConsent(Object status) {
    return 'Samtycke till forskning: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'Status för samtycke till forskning: $status';
  }

  @override
  String get consentAgreed => 'Godkänt';

  @override
  String get consentDeclined => 'Avböjt';

  @override
  String get consentNotSet => 'Inte angivet';

  @override
  String get consentUnavailable => 'Inte tillgängligt';

  @override
  String get editResearchConsent => 'Ändra samtycke till forskning';

  @override
  String get savingPreferences => 'Sparar inställningar...';

  @override
  String get preferencesSaveFailed =>
      'Det gick inte att spara. Tidigare inställningar har återställts.';

  @override
  String get displaySettingsSaved => 'Visningsinställningar sparade';

  @override
  String get inputModeSaved => 'Inmatningssätt sparat';

  @override
  String get showPadModule => 'Visa bindmodulen';

  @override
  String get showPadModuleHint =>
      'Påverkar bara startsidan, inte sparade registreringar';

  @override
  String get showRealtimeBleeding => 'Visa aktuell blödningsmängd';

  @override
  String get showRealtimeBleedingHint =>
      'Döljer bara sammanfattningen, registreringar och analys påverkas inte';

  @override
  String get inputMode => 'Inmatningsläge';

  @override
  String get inputModeHint =>
      'I precisionsläget anger du blödningsmängden med ett reglage. I snabbläget trycker du på knappar för att lägga till.';

  @override
  String get padPrecisionMode => 'Precisionsläge för bindor';

  @override
  String get tamponPrecisionMode => 'Precisionsläge för tamponger';

  @override
  String get dragSliderInput => 'Dra reglaget för att registrera';

  @override
  String get quickButtonInput => 'Tryck på en knapp för att lägga till snabbt';

  @override
  String get padPrecisionPreview =>
      'Förhandsvisning av precisionsläge för bindor';

  @override
  String get tamponPrecisionPreview =>
      'Förhandsvisning av precisionsläge för tamponger';

  @override
  String get previewSpecifications => 'Visa storlekar och mängdförhandsvisning';

  @override
  String get previewTamponHeight =>
      'Visa storlek och förhandsvisning av mättnad';

  @override
  String get previewEnabledEffect => 'Förhandsvisa det aktiverade läget';

  @override
  String get padPreviewTitle => 'Binda · Förhandsvisning av precisionsläge';

  @override
  String get tamponPreviewTitle =>
      'Tampong · Förhandsvisning av precisionsläge';

  @override
  String get precisionEnabledCaption =>
      'Precisionsinmatning är på. Startsidan använder samma storlekar och reglage.';

  @override
  String get tamponPrecisionEnabledCaption =>
      'Precisionsinmatning är på. Mättnadshöjden ändras med blödningsmängden.';

  @override
  String get quickModeCaption =>
      'Snabbläget är aktivt. Slå på precisionsläget för att använda reglaget på startsidan.';

  @override
  String get padUnit => 'mL / binda';

  @override
  String get tamponUnit => 'mL / tampong';

  @override
  String get padLiner => 'Trosskydd';

  @override
  String get padDay => 'Dag';

  @override
  String get padNight => 'Natt';

  @override
  String get padPants => 'Menstrosor';

  @override
  String get tamponMini => 'Mini';

  @override
  String get tamponRegular => 'Normal';

  @override
  String get tamponLarge => 'Super';

  @override
  String get tamponSuper => 'Super Plus';

  @override
  String get pad => 'Binda';

  @override
  String get tampon => 'Tampong';

  @override
  String bleedingVolume(Object volume) {
    return 'Mängd $volume';
  }

  @override
  String get volumeLow => 'Liten';

  @override
  String get volumeMedium => 'Medel';

  @override
  String get volumeHigh => 'Riklig';

  @override
  String get preview => 'Förhandsvisning';

  @override
  String get done => 'Klar';

  @override
  String get submitFeedback => 'Skicka feedback';

  @override
  String get deleteAccount => 'Radera konto';

  @override
  String get deleteAccountDescription =>
      'När du raderar ditt konto loggas du ut direkt. Om du registrerar dig igen med samma e-post skapas ett nytt konto, och nuvarande data återställs inte.';

  @override
  String get confirmCurrentEmail =>
      'Ange din nuvarande e-post för att bekräfta raderingen:';

  @override
  String get confirmEmail => 'Bekräfta e-post';

  @override
  String get deletingAccountState =>
      'Raderar ditt konto och avslutar den aktuella sessionen...';

  @override
  String get cancel => 'Avbryt';

  @override
  String get deleting => 'Raderar...';

  @override
  String get confirmDelete => 'Bekräfta radering';

  @override
  String get confirmDeleteEmailError =>
      'Ange e-postadressen du är inloggad med för att bekräfta raderingen';

  @override
  String get accountDeleted =>
      'Kontot har raderats. En ny registrering skapar ett nytt konto.';

  @override
  String get guestBanner =>
      'Gästläge: kunskapsbanken är tillgänglig, men registrering och analys kräver inloggning.';

  @override
  String get goToLogin => 'Logga in';

  @override
  String get continueAfterLogin => 'Fortsätt efter inloggning';

  @override
  String get loginRequired => 'Logga in för att använda den här funktionen.';

  @override
  String get loginBenefitDescription =>
      'Logga in för att spara dagliga registreringar, se analyser och synka data mellan enheter.';

  @override
  String get loginBenefitRecords => 'Dina registreringar sparas säkert';

  @override
  String get loginBenefitAnalysis => 'Automatisk cykelanalys';

  @override
  String get loginBenefitSync => 'Synka mellan enheter';

  @override
  String get browseFirst => 'Titta runt först';

  @override
  String get language => 'Språk';

  @override
  String get languageSystem => 'System';

  @override
  String get languageZh => 'Kinesiska';

  @override
  String get languageEn => 'Engelska';

  @override
  String get apiBaseUrl => 'API-bas-URL';

  @override
  String get copyTokenHint =>
      'Flutter-klienten använder Bearer-token-autentisering och är inte beroende av cookies.';

  @override
  String get loggedOut => 'Utloggad';

  @override
  String get onboardingTitle => 'Introduktion';

  @override
  String get onboardingSubtitle =>
      'Repot har redan fullständiga API:er för introduktionen. Flutter visar först en platshållarsida och kan sedan följa Taro-flödet.';

  @override
  String get goToHome => 'Till startsidan';

  @override
  String get unknown => 'Inte angivet';

  @override
  String get authenticated => 'Inloggad';

  @override
  String get notAuthenticated => 'Utloggad';

  @override
  String get useTampon => 'Aktivera tampongmodulen';

  @override
  String get refresh => 'Uppdatera';

  @override
  String get loading => 'Läser in...';

  @override
  String get retry => 'Försök igen';

  @override
  String get guestGateTitle => 'Inloggning krävs';

  @override
  String get guestGateDescription =>
      'Kunskapsbanken är öppen för alla. Registrering, analys och inställningar kräver inloggning.';

  @override
  String get backToEncyclopedia => 'Tillbaka till kunskapsbanken';

  @override
  String get feedbackTitle => 'Feedback';

  @override
  String get feedbackType => 'Typ av ärende';

  @override
  String get feedbackBug => 'Fel';

  @override
  String get feedbackExperience => 'Användbarhet';

  @override
  String get feedbackFeature => 'Önskad funktion';

  @override
  String get feedbackContent => 'Innehåll';

  @override
  String get feedbackOther => 'Övrigt';

  @override
  String get feedbackSubmitted => 'Skickat';

  @override
  String get feedbackDraftRestored => 'Tidigare utkast återställt';

  @override
  String get feedbackDraftHint => 'Utkastet sparas automatiskt';

  @override
  String feedbackDraftSaved(Object time) {
    return 'Utkast sparat $time';
  }

  @override
  String get feedbackDescription => 'Beskrivning';

  @override
  String get feedbackDescriptionHint =>
      'Beskriv vad du gjorde, vad du förväntade dig och vad som hände';

  @override
  String get feedbackSpecificHint =>
      'Konkreta detaljer hjälper oss att undersöka';

  @override
  String get feedbackMinimumHint => 'Ange minst 5 tecken';

  @override
  String get feedbackContact => 'Kontakt (valfritt)';

  @override
  String get feedbackContactHint => 'E-post / WeChat / telefon';

  @override
  String get submitting => 'Skickar...';

  @override
  String get cycleDetail => 'Cykeldetaljer';

  @override
  String get cycleShareCopied => 'Delningssökväg för cykeln kopierad';

  @override
  String get cycleSummaryCopied => 'Cykelsammanfattning kopierad';

  @override
  String get copyCycleSummary => 'Kopiera cykelsammanfattning';

  @override
  String get explanationLinkCopied => 'Förklaringslänk kopierad';

  @override
  String get dailyDetails => 'Detaljer per dag';

  @override
  String get noBleedingDays =>
      'Inga blödningsdagar registrerade för den här cykeln.';

  @override
  String get productSettlement => 'Produktsammanställning';

  @override
  String get cycleLoadFailed => 'Det gick inte att läsa in cykeldetaljer';

  @override
  String daysAndVolume(Object days, Object volume) {
    return '$days dagar · ${volume}mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'Färg $color · koagel $clot · symtom $symptoms';
  }

  @override
  String get notRecorded => 'Inte registrerat';

  @override
  String get level => 'Nivå';

  @override
  String get distribution => 'Fördelning';

  @override
  String get color => 'Färg';

  @override
  String get clot => 'Koagel';

  @override
  String get distributionAbnormal => 'Avvikande fördelning';

  @override
  String get colorAbnormal => 'Avvikande färg';

  @override
  String get clotAbnormal => 'Avvikande koagel';

  @override
  String get trendStable => 'Den övergripande trenden är stabil';

  @override
  String summaryHighlights(Object highlights) {
    return 'Att notera: $highlights';
  }

  @override
  String get encyclopediaTitle => 'Kunskapsbank';

  @override
  String get encyclopediaSubtitle => 'Förstå mängd, risker och förändringar.';

  @override
  String get encyclopediaNote => 'HÄLSOTIPS';

  @override
  String get encyclopediaHeroTitle => 'Gör mensmängden tydlig';

  @override
  String get encyclopediaHeroBody =>
      'Mensmängden går att förstå och uppskatta. Den är en verklig hälsosignal.';

  @override
  String get copiedLink => 'Länken har kopierats';

  @override
  String get collapse => 'Fäll ihop';

  @override
  String get expand => 'Fäll ut';

  @override
  String get keyPoints => 'Viktigt att veta';

  @override
  String get redFlags => 'Varningstecken';

  @override
  String get kbVitalTag => 'Registrering';

  @override
  String get kbVitalTitle => 'Menstruationen är ett vitalt tecken';

  @override
  String get kbVitalLead =>
      'Cykelns timing, mängd, färg, smärta och blödningsmönster säger alla något.';

  @override
  String get kbVitalBody1 =>
      'Se varje mens som en månatlig hälsoögonblicksbild, så upptäcker du riklig blödning, risk för blodbrist eller ihållande smärta tidigare.';

  @override
  String get kbVitalBody2 =>
      'Regelbundna registreringar gör vaga symtom till jämförbar data som du kan diskutera med vården.';

  @override
  String get kbVitalBullet1 =>
      'Följ förändringar för att se dem tydligt, utan oro';

  @override
  String get kbVitalBullet2 => 'Mönster betyder mer än en enskild ovanlig dag';

  @override
  String get kbVitalBullet3 => 'Tydliga beskrivningar ger bättre beslut';

  @override
  String get kbNormalTag => 'Grunder';

  @override
  String get kbNormalTitle =>
      'Känn till det vanliga spannet för att se förändringar';

  @override
  String get kbNormalLead => 'Mens handlar om mer än om den kommer eller inte.';

  @override
  String get kbNormalBody =>
      'Se på timing, längd, mängd, koagel, färg och smärta tillsammans. Plötsliga förändringar förtjänar uppmärksamhet.';

  @override
  String get kbNormalBullet1 =>
      'Cykler på 21–35 dagar är vanliga; ditt eget mönster är det viktiga';

  @override
  String get kbNormalBullet2 =>
      'Mensen varar oftast 3–7 dagar; blödning i mer än 8 dagar är förlängd och bör uppmärksammas';

  @override
  String get kbNormalBullet3 =>
      '20–80 mL per cykel är vanligt; betydligt mer kan tyda på en risk';

  @override
  String get kbNormalBullet4 =>
      'Ofta stora koagel, trötthet, yrsel eller läckage på natten är värda att registrera';

  @override
  String get kbRiskTag => 'Risk';

  @override
  String get kbRiskTitle => 'Riklig blödning är lätt att förbise';

  @override
  String get kbRiskLead =>
      'Riklig mens är inget tecken på bättre hälsa och ska inte ignoreras.';

  @override
  String get kbRiskBody =>
      'Var uppmärksam om du behöver byta skydd ofta, om sömn eller arbete störs, eller om du blir trött och yr.';

  @override
  String get kbRiskFlag1 =>
      'Blöder igenom en binda eller tampong varje timme i flera timmar';

  @override
  String get kbRiskFlag2 =>
      'Byter skydd under natten eller kombinerar flera skydd';

  @override
  String get kbRiskFlag3 => 'Blödning i mer än 7 dagar som påverkar vardagen';

  @override
  String get kbRiskFlag4 => 'Trötthet, yrsel, hjärtklappning eller andfåddhet';

  @override
  String get kbTrackTag => 'Checklista';

  @override
  String get kbTrackTitle => 'Registrera 6 användbara aspekter';

  @override
  String get kbTrackLead => 'Några få, regelbundna registreringar räcker.';

  @override
  String get kbTrackBody =>
      'De här aspekterna ger underlag för trendanalys och risksignaler.';

  @override
  String get kbTrackBullet1 => 'Startdatum, slutdatum och längd';

  @override
  String get kbTrackBullet2 => 'Daglig mängd eller hur ofta du byter skydd';

  @override
  String get kbTrackBullet3 => 'Färg och koagel';

  @override
  String get kbTrackBullet4 => 'Smärtnivå och läkemedel';

  @override
  String get kbTrackBullet5 => 'Blödning utanför mensen';

  @override
  String get kbTrackBullet6 => 'Förändringar i energi och sömn';

  @override
  String get homeSubtitleActive =>
      'Registrera dagligen. Utkast sparas automatiskt.';

  @override
  String get firstDayGuide =>
      'Hoppade till ditt senaste startdatum. Registrera den här dagen först.';

  @override
  String get earliestDateReached => 'Tidigaste datum nått';

  @override
  String get todayReached => 'Du är redan på idag';

  @override
  String deletedEvent(Object target) {
    return '$target raderad';
  }

  @override
  String get undo => 'Ångra';

  @override
  String get editEvent => 'Redigera registrering';

  @override
  String get padType => 'Typ av binda';

  @override
  String get tamponModel => 'Tampongstorlek';

  @override
  String get clotType => 'Typ av koagel';

  @override
  String get smallClot => 'Litet koagel';

  @override
  String get largeClot => 'Stort koagel';

  @override
  String get delete => 'Radera';

  @override
  String get saveChanges => 'Spara ändringar';

  @override
  String get recordSaved => 'Registreringen har sparats';

  @override
  String get recordSaveFailedDraftKept =>
      'Det gick inte att skicka. Ändringarna finns kvar i ditt lokala utkast.';

  @override
  String get recentDays => 'Senaste 14 dagarna';

  @override
  String get dateStripHint =>
      'Tryck på ett datum för att byta. Prickar visar färg, siffror visar mängd.';

  @override
  String get previousDay => 'Föregående dag';

  @override
  String get nextDay => 'Nästa dag';

  @override
  String get today => 'Idag';

  @override
  String get switching => 'Byter';

  @override
  String get todayLimit => 'Idag nått';

  @override
  String get markColorAndClots => 'Markera färg och koagel';

  @override
  String get colorAndSymptoms => 'Färg och symtom';

  @override
  String get addSmallClot => '+ Litet koagel';

  @override
  String get addLargeClot => '+ Stort koagel';

  @override
  String get recordedItems => 'Registrerade poster';

  @override
  String get todayRecords => 'Dagens registreringar';

  @override
  String get noRecordsToday => 'Inga registreringar idag ännu.';

  @override
  String get saveRecord => 'Spara registrering';

  @override
  String get synced => 'Synkad';

  @override
  String symptomEvent(Object name) {
    return 'Symtom · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'Binda · $type · ${volume}mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'Tampong · $model · ${volume}mL';
  }

  @override
  String quotedEvent(Object name) {
    return '”$name”';
  }

  @override
  String get symptom => 'Symtom';

  @override
  String get padRecord => 'Bindregistrering';

  @override
  String get tamponRecord => 'Tampongregistrering';

  @override
  String get colorPink => 'Rosa';

  @override
  String get colorRed => 'Röd';

  @override
  String get colorRust => 'Rostbrun';

  @override
  String get colorDark => 'Mörkröd';

  @override
  String get colorBrown => 'Brun';

  @override
  String get draftPending => 'Utkast väntar';

  @override
  String todayTotal(Object volume) {
    return 'Totalt idag ${volume}mL';
  }

  @override
  String get realtimeVolumeHidden => 'Aktuell mängd dold';

  @override
  String get clotEstimate => 'Uppskattat koagel';

  @override
  String get syncing => 'Synkar';

  @override
  String draftSavedAt(Object time) {
    return 'Utkast sparat $time';
  }

  @override
  String syncedAt(Object time) {
    return 'Synkad $time';
  }

  @override
  String get cloudRecord => 'Molnregistrering';

  @override
  String get quickInput => 'Lägg till snabbt';

  @override
  String get additionalInput => 'Lägg till mer';

  @override
  String get precisionInputHint => 'Dra för att välja ett exakt mL-värde.';

  @override
  String get quickInputHint => 'Tryck på ett förval för att lägga till snabbt.';

  @override
  String addVolume(Object volume) {
    return 'Lägg till ${volume}mL';
  }

  @override
  String get tapToAdd => 'Tryck för att lägga till';

  @override
  String get reviewBeforeSubmit => 'Granska innan du skickar';

  @override
  String get submitAndStart => 'Skicka och börja registrera';

  @override
  String completedProgress(Object current, Object total) {
    return '$current/$total klara';
  }

  @override
  String get previousQuestion => 'Föregående';

  @override
  String get skip => 'Hoppa över';

  @override
  String get nextQuestion => 'Nästa';

  @override
  String get submittingShort => 'Skickar';

  @override
  String get searchAndSelect => 'Sök och välj';

  @override
  String get uncertain => 'Osäker';

  @override
  String get uncertainOrForgot => 'Osäker / minns inte';

  @override
  String get preferNotToSay => 'Vill inte svara';

  @override
  String get selectDate => 'Välj datum';

  @override
  String get exactDate => 'Exakt datum';

  @override
  String get yearMonthOnly => 'Bara år och månad';

  @override
  String get year => 'År';

  @override
  String get month => 'Månad';

  @override
  String get analysisSubtitleActive => 'Se risker och förändringar i cykeln.';

  @override
  String loadFailedWithError(Object error) {
    return 'Det gick inte att läsa in: $error';
  }

  @override
  String get priorityRisks => 'Viktigaste riskerna';

  @override
  String get allCycles => 'Alla cykler';

  @override
  String get cycles => 'Cykler';

  @override
  String get noCycles => 'Inga cykler finns att analysera ännu.';

  @override
  String get moreCycles => 'Fler cykler';

  @override
  String get riskLinkCopied => 'Källänk kopierad';

  @override
  String get sharing => 'Delar...';

  @override
  String get share => 'Dela';

  @override
  String get scoreUnit => 'p';

  @override
  String get regularity => 'Regelbundenhet';

  @override
  String get recentCycle => 'Senaste cykeln';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · $days dagar · ${volume}mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · $days dagars intervall';
  }

  @override
  String get sourceAcogVital => 'ACOG: Menstruationscykeln som vitalt tecken';

  @override
  String get sourceMayoCycle => 'Mayo Clinic: Grunderna om menstruationscykeln';

  @override
  String get sourceCdcHeavy => 'CDC: Riklig menstruationsblödning';

  @override
  String get sourceNhsHeavy => 'NHS: Riklig mens';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic: Riklig menstruationsblödning';

  @override
  String get sourceWhoEndometriosis => 'WHO: Endometrios';

  @override
  String get ritualRecordSavedTitle => 'Registrerat';

  @override
  String get ritualRecordSavedBody => 'Dagens kroppsdata är sparad och trygg.';

  @override
  String get ritualFirstRecordTitle => 'Din första registrering';

  @override
  String get ritualFirstRecordBody =>
      'Här börjar din kroppsdata. Fortsätt registrera, så framträder mönster.';

  @override
  String get ritualOnboardingTitle => 'Din kroppsprofil är klar';

  @override
  String get ritualOnboardingBody =>
      'Från och med nu hjälper varje registrering dig att förstå dig själv lite bättre.';

  @override
  String get suggestEntry => 'Föreslå en idé';

  @override
  String get suggestBody =>
      'Känns något fel, eller saknar du en funktion? Teamet läser varje meddelande.';

  @override
  String get suggestHint => 'Beskriv din idé eller problemet du stötte på…';

  @override
  String get suggestSend => 'Skicka';

  @override
  String get suggestThanks =>
      'Ditt förslag har nått teamet. Vi läser vartenda ett.';

  @override
  String get suggestFailed => 'Det gick inte att skicka. Försök igen.';
}
