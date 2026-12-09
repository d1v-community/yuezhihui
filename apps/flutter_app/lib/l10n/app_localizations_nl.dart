// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline =>
      'Inloggen via e-mail, kennismaking en dagelijks bijhouden.';

  @override
  String get connecting => 'Verbinden...';

  @override
  String get continueAction => 'Doorgaan';

  @override
  String get login => 'Inloggen';

  @override
  String get logout => 'Uitloggen';

  @override
  String get email => 'E-mail';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'Code versturen';

  @override
  String get verificationCode => 'Verificatiecode';

  @override
  String get verifyAndLogin => 'Verifiëren en inloggen';

  @override
  String get resendCode => 'Opnieuw versturen';

  @override
  String get verifyEmail => 'E-mail verifiëren';

  @override
  String get enterEmail => 'Vul je e-mail in';

  @override
  String get editEmail => 'Wijzigen';

  @override
  String get clearEmail => 'E-mail wissen';

  @override
  String get enterCode => 'Vul de verificatiecode in';

  @override
  String get codePlaceholder => 'Vul de 6-cijferige code in';

  @override
  String get pasteCode => 'Code plakken';

  @override
  String get resendAvailable => 'Je kunt de code opnieuw versturen';

  @override
  String resendCountdown(int seconds) {
    return 'Opnieuw versturen over $seconds s';
  }

  @override
  String get devCode => 'Verificatiecode (ontwikkeling)';

  @override
  String get codeCopied => 'Verificatiecode gekopieerd';

  @override
  String get copyCode => 'Code kopiëren';

  @override
  String get fillAndLogin => 'Invullen en inloggen';

  @override
  String get browseEncyclopedia => 'Encyclopedie bekijken';

  @override
  String get codeResent => 'Er is een nieuwe verificatiecode verstuurd';

  @override
  String get clipboardCodeMissing => 'Het klembord bevat geen 6-cijferige code';

  @override
  String get emailCodeLogin => 'Inloggen met e-mailcode';

  @override
  String get codeSentDescription =>
      'We hebben een 6-cijferige verificatiecode naar je e-mail gestuurd.';

  @override
  String get verificationStep => 'Verifiëren';

  @override
  String get sendCodeFailed =>
      'De verificatiecode kon niet worden verstuurd. Probeer het opnieuw.';

  @override
  String get invalidOrExpiredCode =>
      'De verificatiecode is ongeldig of verlopen.';

  @override
  String get loginFailed => 'Inloggen mislukt. Probeer het opnieuw.';

  @override
  String get unexpectedError => 'Er ging iets mis. Probeer het opnieuw.';

  @override
  String get codeSentHint => 'Er is een code naar dit e-mailadres gestuurd.';

  @override
  String get marketingHint => 'We sturen geen marketingmails.';

  @override
  String get invalidEmail => 'Vul een geldig e-mailadres in.';

  @override
  String get invalidCode => 'Vul de 6-cijferige code in.';

  @override
  String get loadFailed => 'Laden mislukt. Probeer het opnieuw.';

  @override
  String get homeTab => 'Vandaag';

  @override
  String get analysisTab => 'Analyse';

  @override
  String get encyclopediaTab => 'Encyclopedie';

  @override
  String get settingsTab => 'Instellingen';

  @override
  String get homeTitle => 'Dagelijks bijhouden';

  @override
  String get homeSubtitle =>
      'Behoudt de lichte kaartlay-out en zachte achtergrond van de Taro-app.';

  @override
  String get openOnboarding => 'Kennismaking voortzetten';

  @override
  String get viewAnalysis => 'Analyse bekijken';

  @override
  String get todaySummary => 'Vandaag';

  @override
  String get signedInAs => 'Ingelogd als';

  @override
  String get analysisTitle => 'Analyse';

  @override
  String get analysisSubtitle =>
      'Registraties worden in cycli gegroepeerd, met trends en risicosignalen.';

  @override
  String get startAnalysis => 'Analyse starten';

  @override
  String get healthScore => 'Gezondheidsscore';

  @override
  String get cycleCount => 'Aantal cycli';

  @override
  String get trend => 'Trend';

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get settingsSubtitle =>
      'Account, privacy en voorkeuren voor bijhouden.';

  @override
  String get signedInAccount => 'Ingelogd account';

  @override
  String get accountSection => 'Account';

  @override
  String get privacyLanguageSection => 'Privacy en taal';

  @override
  String get recordDisplaySection => 'Weergave';

  @override
  String get supportFeedbackSection => 'Hulp en feedback';

  @override
  String get nickname => 'Bijnaam';

  @override
  String get nicknameSaved => 'Bijnaam opgeslagen';

  @override
  String get saving => 'Opslaan...';

  @override
  String get saveNickname => 'Bijnaam opslaan';

  @override
  String get tamponHabit => 'Ik gebruik tampons';

  @override
  String get tamponHabitHint =>
      'Wordt gesynchroniseerd met je account en bepaalt of tampons op de startpagina verschijnen';

  @override
  String get showTamponRecords => 'Tampons tonen';

  @override
  String get hideTamponRecords => 'Tampons verbergen';

  @override
  String researchConsent(Object status) {
    return 'Toestemming voor onderzoek: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'Status toestemming voor onderzoek: $status';
  }

  @override
  String get consentAgreed => 'Akkoord';

  @override
  String get consentDeclined => 'Geweigerd';

  @override
  String get consentNotSet => 'Niet ingesteld';

  @override
  String get consentUnavailable => 'Niet beschikbaar';

  @override
  String get editResearchConsent => 'Toestemming voor onderzoek wijzigen';

  @override
  String get savingPreferences => 'Voorkeuren opslaan...';

  @override
  String get preferencesSaveFailed =>
      'Opslaan mislukt. Vorige instellingen hersteld.';

  @override
  String get displaySettingsSaved => 'Weergave-instellingen opgeslagen';

  @override
  String get inputModeSaved => 'Invoermethode opgeslagen';

  @override
  String get showPadModule => 'Maandverbandmodule tonen';

  @override
  String get showPadModuleHint =>
      'Heeft alleen invloed op de startpagina, niet op opgeslagen registraties';

  @override
  String get showRealtimeBleeding => 'Actueel bloedverlies tonen';

  @override
  String get showRealtimeBleedingHint =>
      'Verbergt alleen het overzicht; registraties en analyse blijven ongewijzigd';

  @override
  String get inputMode => 'Invoermodus';

  @override
  String get inputModeHint =>
      'In de precisiemodus stel je het bloedverlies in met een schuifregelaar. In de snelle modus tik je op knoppen om toe te voegen.';

  @override
  String get padPrecisionMode => 'Precisiemodus maandverband';

  @override
  String get tamponPrecisionMode => 'Precisiemodus tampons';

  @override
  String get dragSliderInput => 'Versleep de schuifregelaar om te registreren';

  @override
  String get quickButtonInput => 'Tik op een knop om snel toe te voegen';

  @override
  String get padPrecisionPreview => 'Voorbeeld precisiemodus maandverband';

  @override
  String get tamponPrecisionPreview => 'Voorbeeld precisiemodus tampons';

  @override
  String get previewSpecifications =>
      'Bekijk maten en voorbeeld van de hoeveelheid';

  @override
  String get previewTamponHeight =>
      'Bekijk maat en voorbeeld van de verzadiging';

  @override
  String get previewEnabledEffect => 'Bekijk de ingeschakelde modus';

  @override
  String get padPreviewTitle => 'Maandverband · Voorbeeld precisiemodus';

  @override
  String get tamponPreviewTitle => 'Tampon · Voorbeeld precisiemodus';

  @override
  String get precisionEnabledCaption =>
      'Precisie-invoer is ingeschakeld. De startpagina gebruikt dezelfde maten en schuifregelaar.';

  @override
  String get tamponPrecisionEnabledCaption =>
      'Precisie-invoer is ingeschakeld. De verzadigingshoogte verandert mee met het bloedverlies.';

  @override
  String get quickModeCaption =>
      'De snelle modus is actief. Schakel de precisiemodus in om op de startpagina een schuifregelaar te gebruiken.';

  @override
  String get padUnit => 'mL / verband';

  @override
  String get tamponUnit => 'mL / tampon';

  @override
  String get padLiner => 'Inlegkruisje';

  @override
  String get padDay => 'Dag';

  @override
  String get padNight => 'Nacht';

  @override
  String get padPants => 'Menstruatieondergoed';

  @override
  String get tamponMini => 'Mini';

  @override
  String get tamponRegular => 'Normaal';

  @override
  String get tamponLarge => 'Super';

  @override
  String get tamponSuper => 'Super Plus';

  @override
  String get pad => 'Maandverband';

  @override
  String get tampon => 'Tampon';

  @override
  String bleedingVolume(Object volume) {
    return 'Hoeveelheid $volume';
  }

  @override
  String get volumeLow => 'Weinig';

  @override
  String get volumeMedium => 'Gemiddeld';

  @override
  String get volumeHigh => 'Veel';

  @override
  String get preview => 'Voorbeeld';

  @override
  String get done => 'Klaar';

  @override
  String get submitFeedback => 'Feedback versturen';

  @override
  String get deleteAccount => 'Account verwijderen';

  @override
  String get deleteAccountDescription =>
      'Als je je account verwijdert, word je direct uitgelogd. Opnieuw registreren met hetzelfde e-mailadres maakt een nieuw account aan en herstelt je huidige gegevens niet.';

  @override
  String get confirmCurrentEmail =>
      'Vul je huidige e-mailadres in om het verwijderen te bevestigen:';

  @override
  String get confirmEmail => 'E-mail bevestigen';

  @override
  String get deletingAccountState =>
      'Je account wordt verwijderd en de huidige sessie wordt beëindigd...';

  @override
  String get cancel => 'Annuleren';

  @override
  String get deleting => 'Verwijderen...';

  @override
  String get confirmDelete => 'Verwijderen bevestigen';

  @override
  String get confirmDeleteEmailError =>
      'Vul het e-mailadres in waarmee je bent ingelogd om het verwijderen te bevestigen';

  @override
  String get accountDeleted =>
      'Account verwijderd. Opnieuw registreren maakt een nieuw account aan.';

  @override
  String get guestBanner =>
      'Gastmodus: de encyclopedie is beschikbaar, maar voor bijhouden en analyse moet je inloggen.';

  @override
  String get goToLogin => 'Inloggen';

  @override
  String get continueAfterLogin => 'Doorgaan na inloggen';

  @override
  String get loginRequired => 'Log in om deze functie te gebruiken.';

  @override
  String get loginBenefitDescription =>
      'Log in om dagelijkse registraties op te slaan, analyses te bekijken en gegevens tussen apparaten te synchroniseren.';

  @override
  String get loginBenefitRecords => 'Je registraties veilig bewaard';

  @override
  String get loginBenefitAnalysis => 'Automatische cyclusanalyse';

  @override
  String get loginBenefitSync => 'Synchroniseren tussen apparaten';

  @override
  String get browseFirst => 'Eerst rondkijken';

  @override
  String get language => 'Taal';

  @override
  String get languageSystem => 'Systeem';

  @override
  String get languageZh => 'Chinees';

  @override
  String get languageEn => 'Engels';

  @override
  String get apiBaseUrl => 'API-basis-URL';

  @override
  String get copyTokenHint =>
      'De Flutter-client gebruikt Bearer-tokenauthenticatie en is niet afhankelijk van cookies.';

  @override
  String get loggedOut => 'Uitgelogd';

  @override
  String get onboardingTitle => 'Kennismaking';

  @override
  String get onboardingSubtitle =>
      'De repository heeft al volledige onboarding-API\'s. Flutter toont eerst een tijdelijke pagina en kan daarna de Taro-flow volgen.';

  @override
  String get goToHome => 'Naar startpagina';

  @override
  String get unknown => 'Niet ingesteld';

  @override
  String get authenticated => 'Ingelogd';

  @override
  String get notAuthenticated => 'Uitgelogd';

  @override
  String get useTampon => 'Tamponmodule inschakelen';

  @override
  String get refresh => 'Vernieuwen';

  @override
  String get loading => 'Laden...';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get guestGateTitle => 'Inloggen vereist';

  @override
  String get guestGateDescription =>
      'De encyclopedie is openbaar. Voor bijhouden, analyse en instellingen moet je inloggen.';

  @override
  String get backToEncyclopedia => 'Terug naar encyclopedie';

  @override
  String get feedbackTitle => 'Feedback';

  @override
  String get feedbackType => 'Soort probleem';

  @override
  String get feedbackBug => 'Fout';

  @override
  String get feedbackExperience => 'Gebruiksgemak';

  @override
  String get feedbackFeature => 'Functieverzoek';

  @override
  String get feedbackContent => 'Inhoud';

  @override
  String get feedbackOther => 'Overig';

  @override
  String get feedbackSubmitted => 'Verstuurd';

  @override
  String get feedbackDraftRestored => 'Vorig concept hersteld';

  @override
  String get feedbackDraftHint => 'Concept wordt automatisch opgeslagen';

  @override
  String feedbackDraftSaved(Object time) {
    return 'Concept opgeslagen $time';
  }

  @override
  String get feedbackDescription => 'Beschrijving';

  @override
  String get feedbackDescriptionHint =>
      'Beschrijf wat je deed, wat je verwachtte en wat je zag';

  @override
  String get feedbackSpecificHint =>
      'Concrete details helpen ons bij het onderzoeken';

  @override
  String get feedbackMinimumHint => 'Vul minstens 5 tekens in';

  @override
  String get feedbackContact => 'Contact (optioneel)';

  @override
  String get feedbackContactHint => 'E-mail / WeChat / telefoon';

  @override
  String get submitting => 'Versturen...';

  @override
  String get cycleDetail => 'Cyclusdetails';

  @override
  String get cycleShareCopied => 'Deelpad van cyclus gekopieerd';

  @override
  String get cycleSummaryCopied => 'Cyclusoverzicht gekopieerd';

  @override
  String get copyCycleSummary => 'Cyclusoverzicht kopiëren';

  @override
  String get explanationLinkCopied => 'Uitleglink gekopieerd';

  @override
  String get dailyDetails => 'Dagdetails';

  @override
  String get noBleedingDays =>
      'Voor deze cyclus zijn geen bloedingsdagen geregistreerd.';

  @override
  String get productSettlement => 'Productoverzicht';

  @override
  String get cycleLoadFailed => 'Cyclusdetails konden niet worden geladen';

  @override
  String daysAndVolume(Object days, Object volume) {
    return '$days dagen · ${volume}mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'Kleur $color · stolsels $clot · klachten $symptoms';
  }

  @override
  String get notRecorded => 'Niet geregistreerd';

  @override
  String get level => 'Niveau';

  @override
  String get distribution => 'Verdeling';

  @override
  String get color => 'Kleur';

  @override
  String get clot => 'Stolsels';

  @override
  String get distributionAbnormal => 'Verdeling afwijkend';

  @override
  String get colorAbnormal => 'Kleur afwijkend';

  @override
  String get clotAbnormal => 'Stolsels afwijkend';

  @override
  String get trendStable => 'De algemene trend is stabiel';

  @override
  String summaryHighlights(Object highlights) {
    return 'Opvallend: $highlights';
  }

  @override
  String get encyclopediaTitle => 'Encyclopedie';

  @override
  String get encyclopediaSubtitle =>
      'Begrijp hoeveelheid, risico\'s en veranderingen.';

  @override
  String get encyclopediaNote => 'GEZONDHEIDSTIP';

  @override
  String get encyclopediaHeroTitle => 'Maak je bloedverlies inzichtelijk';

  @override
  String get encyclopediaHeroBody =>
      'Bloedverlies kun je begrijpen en inschatten. Het is een echt gezondheidssignaal.';

  @override
  String get copiedLink => 'Link gekopieerd';

  @override
  String get collapse => 'Inklappen';

  @override
  String get expand => 'Uitklappen';

  @override
  String get keyPoints => 'Belangrijkste punten';

  @override
  String get redFlags => 'Alarmsignalen';

  @override
  String get kbVitalTag => 'Bijhouden';

  @override
  String get kbVitalTitle => 'Menstruatie is een vitaal teken';

  @override
  String get kbVitalLead =>
      'Cyclusduur, hoeveelheid, kleur, pijn en bloedingspatroon zeggen allemaal iets.';

  @override
  String get kbVitalBody1 =>
      'Zie elke menstruatie als een maandelijkse gezondheidsmomentopname, zodat je hevig bloedverlies, risico op bloedarmoede of aanhoudende pijn eerder opmerkt.';

  @override
  String get kbVitalBody2 =>
      'Door consequent bij te houden worden vage klachten vergelijkbare gegevens die je met een arts kunt bespreken.';

  @override
  String get kbVitalBullet1 =>
      'Houd veranderingen bij om ze helder te zien, zonder zorgen';

  @override
  String get kbVitalBullet2 =>
      'Patronen zijn belangrijker dan één ongewone dag';

  @override
  String get kbVitalBullet3 =>
      'Duidelijke beschrijvingen helpen bij betere beslissingen';

  @override
  String get kbNormalTag => 'Basis';

  @override
  String get kbNormalTitle =>
      'Ken het gebruikelijke bereik om veranderingen te zien';

  @override
  String get kbNormalLead =>
      'Bij menstruatie gaat het om meer dan alleen of ze komt.';

  @override
  String get kbNormalBody =>
      'Bekijk timing, duur, hoeveelheid, stolsels, kleur en pijn samen. Plotselinge veranderingen verdienen aandacht.';

  @override
  String get kbNormalBullet1 =>
      'Cycli van 21–35 dagen zijn gebruikelijk; je eigen patroon is wat telt';

  @override
  String get kbNormalBullet2 =>
      'Een menstruatie duurt meestal 3–7 dagen; bloedverlies langer dan 8 dagen is verlengd en verdient aandacht';

  @override
  String get kbNormalBullet3 =>
      '20–80 mL per cyclus is gebruikelijk; veel meer kan op een risico wijzen';

  @override
  String get kbNormalBullet4 =>
      'Vaak grote stolsels, vermoeidheid, duizeligheid of \'s nachts doorlekken zijn het noteren waard';

  @override
  String get kbRiskTag => 'Risico';

  @override
  String get kbRiskTitle =>
      'Hevig bloedverlies wordt makkelijk over het hoofd gezien';

  @override
  String get kbRiskLead =>
      'Hevig bloedverlies is geen teken van betere gezondheid en moet je niet negeren.';

  @override
  String get kbRiskBody =>
      'Let op als je vaak moet verschonen, je slaap of werk verstoord raakt, of als je moe of duizelig wordt.';

  @override
  String get kbRiskFlag1 =>
      'Een paar uur lang elk uur een verband of tampon doorweekt';

  @override
  String get kbRiskFlag2 =>
      '\'s Nachts verschonen of meerdere producten tegelijk gebruiken';

  @override
  String get kbRiskFlag3 =>
      'Bloedverlies langer dan 7 dagen dat je dagelijks leven verstoort';

  @override
  String get kbRiskFlag4 =>
      'Vermoeidheid, duizeligheid, hartkloppingen of kortademigheid';

  @override
  String get kbTrackTag => 'Checklist';

  @override
  String get kbTrackTitle => 'Houd 6 nuttige aspecten bij';

  @override
  String get kbTrackLead =>
      'Een kleine, consequente set registraties is genoeg.';

  @override
  String get kbTrackBody =>
      'Deze aspecten maken trendanalyse en risicosignalen mogelijk.';

  @override
  String get kbTrackBullet1 => 'Begindatum, einddatum en duur';

  @override
  String get kbTrackBullet2 =>
      'Dagelijkse hoeveelheid of hoe vaak je verschoont';

  @override
  String get kbTrackBullet3 => 'Kleur en stolsels';

  @override
  String get kbTrackBullet4 => 'Pijnniveau en medicijngebruik';

  @override
  String get kbTrackBullet5 => 'Bloedverlies buiten de menstruatie';

  @override
  String get kbTrackBullet6 => 'Veranderingen in energie en slaap';

  @override
  String get homeSubtitleActive =>
      'Houd het dagelijks bij. Concepten worden automatisch opgeslagen.';

  @override
  String get firstDayGuide =>
      'Naar je laatste startdatum gesprongen. Registreer eerst deze dag.';

  @override
  String get earliestDateReached => 'Vroegste datum bereikt';

  @override
  String get todayReached => 'Je bent al bij vandaag';

  @override
  String deletedEvent(Object target) {
    return '$target verwijderd';
  }

  @override
  String get undo => 'Ongedaan maken';

  @override
  String get editEvent => 'Registratie bewerken';

  @override
  String get padType => 'Soort verband';

  @override
  String get tamponModel => 'Tamponmaat';

  @override
  String get clotType => 'Soort stolsel';

  @override
  String get smallClot => 'Klein stolsel';

  @override
  String get largeClot => 'Groot stolsel';

  @override
  String get delete => 'Verwijderen';

  @override
  String get saveChanges => 'Wijzigingen opslaan';

  @override
  String get recordSaved => 'Registratie opgeslagen';

  @override
  String get recordSaveFailedDraftKept =>
      'Versturen mislukt. Je wijzigingen blijven in je lokale concept.';

  @override
  String get recentDays => 'Afgelopen 14 dagen';

  @override
  String get dateStripHint =>
      'Tik op een datum om te wisselen. Stippen tonen de kleur, getallen de hoeveelheid.';

  @override
  String get previousDay => 'Vorige dag';

  @override
  String get nextDay => 'Volgende dag';

  @override
  String get today => 'Vandaag';

  @override
  String get switching => 'Wisselen';

  @override
  String get todayLimit => 'Vandaag bereikt';

  @override
  String get markColorAndClots => 'Kleur en stolsels aangeven';

  @override
  String get colorAndSymptoms => 'Kleur en klachten';

  @override
  String get addSmallClot => '+ Klein stolsel';

  @override
  String get addLargeClot => '+ Groot stolsel';

  @override
  String get recordedItems => 'Geregistreerde items';

  @override
  String get todayRecords => 'Registraties van vandaag';

  @override
  String get noRecordsToday => 'Nog geen registraties vandaag.';

  @override
  String get saveRecord => 'Registratie opslaan';

  @override
  String get synced => 'Gesynchroniseerd';

  @override
  String symptomEvent(Object name) {
    return 'Klacht · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'Verband · $type · ${volume}mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'Tampon · $model · ${volume}mL';
  }

  @override
  String quotedEvent(Object name) {
    return '‘$name’';
  }

  @override
  String get symptom => 'Klacht';

  @override
  String get padRecord => 'Verbandregistratie';

  @override
  String get tamponRecord => 'Tamponregistratie';

  @override
  String get colorPink => 'Roze';

  @override
  String get colorRed => 'Rood';

  @override
  String get colorRust => 'Roestbruin';

  @override
  String get colorDark => 'Donkerrood';

  @override
  String get colorBrown => 'Bruin';

  @override
  String get draftPending => 'Concept in behandeling';

  @override
  String todayTotal(Object volume) {
    return 'Totaal vandaag ${volume}mL';
  }

  @override
  String get realtimeVolumeHidden => 'Actuele hoeveelheid verborgen';

  @override
  String get clotEstimate => 'Schatting stolsels';

  @override
  String get syncing => 'Synchroniseren';

  @override
  String draftSavedAt(Object time) {
    return 'Concept opgeslagen $time';
  }

  @override
  String syncedAt(Object time) {
    return 'Gesynchroniseerd $time';
  }

  @override
  String get cloudRecord => 'Cloudregistratie';

  @override
  String get quickInput => 'Snel toevoegen';

  @override
  String get additionalInput => 'Meer toevoegen';

  @override
  String get precisionInputHint =>
      'Versleep om een exacte mL-waarde te kiezen.';

  @override
  String get quickInputHint =>
      'Tik op een voorinstelling om snel toe te voegen.';

  @override
  String addVolume(Object volume) {
    return '${volume}mL toevoegen';
  }

  @override
  String get tapToAdd => 'Tik om toe te voegen';

  @override
  String get reviewBeforeSubmit => 'Controleer voor het versturen';

  @override
  String get submitAndStart => 'Versturen en beginnen';

  @override
  String completedProgress(Object current, Object total) {
    return '$current/$total voltooid';
  }

  @override
  String get previousQuestion => 'Vorige';

  @override
  String get skip => 'Overslaan';

  @override
  String get nextQuestion => 'Volgende';

  @override
  String get submittingShort => 'Versturen';

  @override
  String get searchAndSelect => 'Zoeken en kiezen';

  @override
  String get uncertain => 'Weet ik niet zeker';

  @override
  String get uncertainOrForgot => 'Weet ik niet zeker / weet ik niet meer';

  @override
  String get preferNotToSay => 'Zeg ik liever niet';

  @override
  String get selectDate => 'Datum kiezen';

  @override
  String get exactDate => 'Exacte datum';

  @override
  String get yearMonthOnly => 'Alleen jaar en maand';

  @override
  String get year => 'Jaar';

  @override
  String get month => 'Maand';

  @override
  String get analysisSubtitleActive =>
      'Bekijk risico\'s en veranderingen in je cyclus.';

  @override
  String loadFailedWithError(Object error) {
    return 'Laden mislukt: $error';
  }

  @override
  String get priorityRisks => 'Belangrijkste risico\'s';

  @override
  String get allCycles => 'Alle cycli';

  @override
  String get cycles => 'Cycli';

  @override
  String get noCycles => 'Nog geen cycli beschikbaar voor analyse.';

  @override
  String get moreCycles => 'Meer cycli';

  @override
  String get riskLinkCopied => 'Bronlink gekopieerd';

  @override
  String get sharing => 'Delen...';

  @override
  String get share => 'Delen';

  @override
  String get scoreUnit => 'pnt';

  @override
  String get regularity => 'Regelmaat';

  @override
  String get recentCycle => 'Recente cyclus';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · $days dagen · ${volume}mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · interval van $days dagen';
  }

  @override
  String get sourceAcogVital => 'ACOG: De menstruatiecyclus als vitaal teken';

  @override
  String get sourceMayoCycle =>
      'Mayo Clinic: Basisinformatie over de menstruatiecyclus';

  @override
  String get sourceCdcHeavy => 'CDC: Hevig menstrueel bloedverlies';

  @override
  String get sourceNhsHeavy => 'NHS: Hevige menstruatie';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic: Hevig menstrueel bloedverlies';

  @override
  String get sourceWhoEndometriosis => 'WHO: Endometriose';

  @override
  String get ritualRecordSavedTitle => 'Geregistreerd';

  @override
  String get ritualRecordSavedBody =>
      'Je lichaamsgegevens van vandaag zijn veilig opgeslagen.';

  @override
  String get ritualFirstRecordTitle => 'Je eerste registratie';

  @override
  String get ritualFirstRecordBody =>
      'Hier beginnen je lichaamsgegevens. Blijf bijhouden, dan worden patronen zichtbaar.';

  @override
  String get ritualOnboardingTitle => 'Je lichaamsprofiel is klaar';

  @override
  String get ritualOnboardingBody =>
      'Vanaf nu helpt elke registratie je om jezelf een beetje beter te begrijpen.';

  @override
  String get suggestEntry => 'Stel een idee voor';

  @override
  String get suggestBody =>
      'Voelt iets niet goed, of mis je een functie? Het team leest elk bericht.';

  @override
  String get suggestHint =>
      'Beschrijf je idee of het probleem waar je tegenaan liep…';

  @override
  String get suggestSend => 'Versturen';

  @override
  String get suggestThanks =>
      'Je suggestie is bij het team aangekomen. We lezen ze allemaal.';

  @override
  String get suggestFailed => 'Versturen is niet gelukt. Probeer het opnieuw.';
}
