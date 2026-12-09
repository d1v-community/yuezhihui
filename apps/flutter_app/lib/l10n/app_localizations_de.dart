// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline =>
      'E-Mail-Anmeldung, Einstieg und tägliches Tracking.';

  @override
  String get connecting => 'Verbinde...';

  @override
  String get continueAction => 'Weiter';

  @override
  String get login => 'Anmelden';

  @override
  String get logout => 'Abmelden';

  @override
  String get email => 'E-Mail';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'Code senden';

  @override
  String get verificationCode => 'Bestätigungscode';

  @override
  String get verifyAndLogin => 'Bestätigen und anmelden';

  @override
  String get resendCode => 'Erneut senden';

  @override
  String get verifyEmail => 'E-Mail bestätigen';

  @override
  String get enterEmail => 'E-Mail eingeben';

  @override
  String get editEmail => 'Ändern';

  @override
  String get clearEmail => 'E-Mail löschen';

  @override
  String get enterCode => 'Bestätigungscode eingeben';

  @override
  String get codePlaceholder => '6-stelligen Code eingeben';

  @override
  String get pasteCode => 'Code einfügen';

  @override
  String get resendAvailable => 'Du kannst den Code erneut senden';

  @override
  String resendCountdown(int seconds) {
    return 'Erneut senden in $seconds s';
  }

  @override
  String get devCode => 'Bestätigungscode (Entwicklung)';

  @override
  String get codeCopied => 'Bestätigungscode kopiert';

  @override
  String get copyCode => 'Code kopieren';

  @override
  String get fillAndLogin => 'Einfügen und anmelden';

  @override
  String get browseEncyclopedia => 'Lexikon ansehen';

  @override
  String get codeResent => 'Ein neuer Bestätigungscode wurde gesendet';

  @override
  String get clipboardCodeMissing =>
      'Die Zwischenablage enthält keinen 6-stelligen Code';

  @override
  String get emailCodeLogin => 'Mit E-Mail-Code anmelden';

  @override
  String get codeSentDescription =>
      'Wir haben dir einen 6-stelligen Bestätigungscode per E-Mail gesendet.';

  @override
  String get verificationStep => 'Bestätigen';

  @override
  String get sendCodeFailed =>
      'Der Bestätigungscode konnte nicht gesendet werden. Bitte versuche es erneut.';

  @override
  String get invalidOrExpiredCode =>
      'Der Bestätigungscode ist ungültig oder abgelaufen.';

  @override
  String get loginFailed =>
      'Anmeldung fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String get unexpectedError =>
      'Etwas ist schiefgelaufen. Bitte versuche es erneut.';

  @override
  String get codeSentHint => 'An diese E-Mail-Adresse wurde ein Code gesendet.';

  @override
  String get marketingHint => 'Wir senden keine Werbe-E-Mails.';

  @override
  String get invalidEmail => 'Gib eine gültige E-Mail-Adresse ein.';

  @override
  String get invalidCode => 'Gib den 6-stelligen Code ein.';

  @override
  String get loadFailed => 'Laden fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String get homeTab => 'Heute';

  @override
  String get analysisTab => 'Analyse';

  @override
  String get encyclopediaTab => 'Lexikon';

  @override
  String get settingsTab => 'Einstellungen';

  @override
  String get homeTitle => 'Tägliches Tracking';

  @override
  String get homeSubtitle =>
      'Übernimmt das helle Kartenlayout und den sanften Hintergrund der Taro-App.';

  @override
  String get openOnboarding => 'Einstieg fortsetzen';

  @override
  String get viewAnalysis => 'Analyse ansehen';

  @override
  String get todaySummary => 'Heute';

  @override
  String get signedInAs => 'Angemeldet als';

  @override
  String get analysisTitle => 'Analyse';

  @override
  String get analysisSubtitle =>
      'Einträge werden zu Zyklen gruppiert, mit Trends und Risikohinweisen.';

  @override
  String get startAnalysis => 'Analyse starten';

  @override
  String get healthScore => 'Gesundheitswert';

  @override
  String get cycleCount => 'Anzahl Zyklen';

  @override
  String get trend => 'Trend';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsSubtitle =>
      'Konto, Datenschutz und Tracking-Einstellungen.';

  @override
  String get signedInAccount => 'Angemeldetes Konto';

  @override
  String get accountSection => 'Konto';

  @override
  String get privacyLanguageSection => 'Datenschutz und Sprache';

  @override
  String get recordDisplaySection => 'Tracking-Anzeige';

  @override
  String get supportFeedbackSection => 'Hilfe und Feedback';

  @override
  String get nickname => 'Spitzname';

  @override
  String get nicknameSaved => 'Spitzname gespeichert';

  @override
  String get saving => 'Speichere...';

  @override
  String get saveNickname => 'Spitzname speichern';

  @override
  String get tamponHabit => 'Ich benutze Tampons';

  @override
  String get tamponHabitHint =>
      'Wird mit deinem Konto synchronisiert und steuert, ob das Tampon-Tracking auf der Startseite erscheint';

  @override
  String get showTamponRecords => 'Tampon-Tracking anzeigen';

  @override
  String get hideTamponRecords => 'Tampon-Tracking ausblenden';

  @override
  String researchConsent(Object status) {
    return 'Forschungseinwilligung: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'Status der Forschungseinwilligung: $status';
  }

  @override
  String get consentAgreed => 'Zugestimmt';

  @override
  String get consentDeclined => 'Abgelehnt';

  @override
  String get consentNotSet => 'Nicht festgelegt';

  @override
  String get consentUnavailable => 'Nicht verfügbar';

  @override
  String get editResearchConsent => 'Forschungseinwilligung ändern';

  @override
  String get savingPreferences => 'Einstellungen werden gespeichert...';

  @override
  String get preferencesSaveFailed =>
      'Speichern fehlgeschlagen. Vorherige Einstellungen wiederhergestellt.';

  @override
  String get displaySettingsSaved => 'Anzeigeeinstellungen gespeichert';

  @override
  String get inputModeSaved => 'Eingabemethode gespeichert';

  @override
  String get showPadModule => 'Binden-Modul anzeigen';

  @override
  String get showPadModuleHint =>
      'Betrifft nur die Anzeige auf der Startseite, nicht gespeicherte Einträge';

  @override
  String get showRealtimeBleeding => 'Aktuelle Blutungsmenge anzeigen';

  @override
  String get showRealtimeBleedingHint =>
      'Blendet nur die Übersicht aus, Einträge und Analyse bleiben unverändert';

  @override
  String get inputMode => 'Eingabemodus';

  @override
  String get inputModeHint =>
      'Im Präzisionsmodus stellst du die Blutungsmenge per Schieberegler ein. Im Schnellmodus fügst du sie per Tippen hinzu.';

  @override
  String get padPrecisionMode => 'Präzisionsmodus Binden';

  @override
  String get tamponPrecisionMode => 'Präzisionsmodus Tampons';

  @override
  String get dragSliderInput => 'Schieberegler ziehen zum Erfassen';

  @override
  String get quickButtonInput => 'Tippen zum schnellen Hinzufügen';

  @override
  String get padPrecisionPreview => 'Vorschau Präzisionsmodus Binden';

  @override
  String get tamponPrecisionPreview => 'Vorschau Präzisionsmodus Tampons';

  @override
  String get previewSpecifications => 'Größen und Mengenvorschau ansehen';

  @override
  String get previewTamponHeight => 'Größe und Sättigungsvorschau ansehen';

  @override
  String get previewEnabledEffect => 'Aktivierten Modus ansehen';

  @override
  String get padPreviewTitle => 'Binde · Vorschau Präzisionsmodus';

  @override
  String get tamponPreviewTitle => 'Tampon · Vorschau Präzisionsmodus';

  @override
  String get precisionEnabledCaption =>
      'Präzisionseingabe ist aktiv. Die Startseite nutzt dieselben Größen und Schieberegler.';

  @override
  String get tamponPrecisionEnabledCaption =>
      'Präzisionseingabe ist aktiv. Die Sättigungshöhe passt sich der Blutungsmenge an.';

  @override
  String get quickModeCaption =>
      'Der Schnellmodus ist aktiv. Aktiviere den Präzisionsmodus, um auf der Startseite den Schieberegler zu nutzen.';

  @override
  String get padUnit => 'mL / Binde';

  @override
  String get tamponUnit => 'mL / Tampon';

  @override
  String get padLiner => 'Slipeinlage';

  @override
  String get padDay => 'Tag';

  @override
  String get padNight => 'Nacht';

  @override
  String get padPants => 'Periodenslip';

  @override
  String get tamponMini => 'Mini';

  @override
  String get tamponRegular => 'Normal';

  @override
  String get tamponLarge => 'Super';

  @override
  String get tamponSuper => 'Super Plus';

  @override
  String get pad => 'Binde';

  @override
  String get tampon => 'Tampon';

  @override
  String bleedingVolume(Object volume) {
    return 'Menge $volume';
  }

  @override
  String get volumeLow => 'Gering';

  @override
  String get volumeMedium => 'Mittel';

  @override
  String get volumeHigh => 'Stark';

  @override
  String get preview => 'Vorschau';

  @override
  String get done => 'Fertig';

  @override
  String get submitFeedback => 'Feedback senden';

  @override
  String get deleteAccount => 'Konto löschen';

  @override
  String get deleteAccountDescription =>
      'Wenn du dein Konto löschst, wirst du sofort abgemeldet. Eine neue Registrierung mit derselben E-Mail-Adresse erstellt ein neues Konto und stellt deine bisherigen Daten nicht wieder her.';

  @override
  String get confirmCurrentEmail =>
      'Gib zur Bestätigung deine aktuelle E-Mail-Adresse ein:';

  @override
  String get confirmEmail => 'E-Mail bestätigen';

  @override
  String get deletingAccountState =>
      'Dein Konto wird gelöscht und die aktuelle Sitzung beendet...';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get deleting => 'Wird gelöscht...';

  @override
  String get confirmDelete => 'Löschen bestätigen';

  @override
  String get confirmDeleteEmailError =>
      'Gib zur Bestätigung die E-Mail-Adresse ein, mit der du angemeldet bist';

  @override
  String get accountDeleted =>
      'Konto gelöscht. Eine neue Registrierung erstellt ein neues Konto.';

  @override
  String get guestBanner =>
      'Gastmodus: Das Lexikon ist verfügbar, für Tracking und Analyse musst du dich anmelden.';

  @override
  String get goToLogin => 'Anmelden';

  @override
  String get continueAfterLogin => 'Nach der Anmeldung fortfahren';

  @override
  String get loginRequired => 'Melde dich an, um diese Funktion zu nutzen.';

  @override
  String get loginBenefitDescription =>
      'Melde dich an, um tägliche Einträge zu speichern, Analysen zu sehen und Daten zwischen Geräten zu synchronisieren.';

  @override
  String get loginBenefitRecords => 'Deine Einträge sicher aufbewahren';

  @override
  String get loginBenefitAnalysis => 'Zyklusanalyse automatisch erstellen';

  @override
  String get loginBenefitSync => 'Geräteübergreifend synchronisieren';

  @override
  String get browseFirst => 'Erst mal umsehen';

  @override
  String get language => 'Sprache';

  @override
  String get languageSystem => 'System';

  @override
  String get languageZh => 'Chinesisch';

  @override
  String get languageEn => 'Englisch';

  @override
  String get apiBaseUrl => 'API-Basis-URL';

  @override
  String get copyTokenHint =>
      'Der Flutter-Client nutzt Bearer-Token-Authentifizierung und keine Cookies.';

  @override
  String get loggedOut => 'Abgemeldet';

  @override
  String get onboardingTitle => 'Einstieg';

  @override
  String get onboardingSubtitle =>
      'Das Repository enthält bereits vollständige Onboarding-APIs. Flutter zeigt zunächst eine Platzhalterseite und kann später dem Taro-Ablauf folgen.';

  @override
  String get goToHome => 'Zur Startseite';

  @override
  String get unknown => 'Nicht festgelegt';

  @override
  String get authenticated => 'Angemeldet';

  @override
  String get notAuthenticated => 'Abgemeldet';

  @override
  String get useTampon => 'Tampon-Modul aktivieren';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get loading => 'Lädt...';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get guestGateTitle => 'Anmeldung erforderlich';

  @override
  String get guestGateDescription =>
      'Das Lexikon ist öffentlich. Für Tracking, Analyse und Einstellungen musst du dich anmelden.';

  @override
  String get backToEncyclopedia => 'Zurück zum Lexikon';

  @override
  String get feedbackTitle => 'Feedback';

  @override
  String get feedbackType => 'Art des Problems';

  @override
  String get feedbackBug => 'Fehler';

  @override
  String get feedbackExperience => 'Bedienung';

  @override
  String get feedbackFeature => 'Funktionswunsch';

  @override
  String get feedbackContent => 'Inhalt';

  @override
  String get feedbackOther => 'Sonstiges';

  @override
  String get feedbackSubmitted => 'Gesendet';

  @override
  String get feedbackDraftRestored => 'Vorheriger Entwurf wiederhergestellt';

  @override
  String get feedbackDraftHint => 'Entwurf wird automatisch gespeichert';

  @override
  String feedbackDraftSaved(Object time) {
    return 'Entwurf gespeichert $time';
  }

  @override
  String get feedbackDescription => 'Beschreibung';

  @override
  String get feedbackDescriptionHint =>
      'Beschreibe, was du getan hast, was du erwartet hast und was passiert ist';

  @override
  String get feedbackSpecificHint =>
      'Konkrete Details helfen uns bei der Prüfung';

  @override
  String get feedbackMinimumHint => 'Mindestens 5 Zeichen eingeben';

  @override
  String get feedbackContact => 'Kontakt (optional)';

  @override
  String get feedbackContactHint => 'E-Mail / WeChat / Telefon';

  @override
  String get submitting => 'Wird gesendet...';

  @override
  String get cycleDetail => 'Zyklusdetails';

  @override
  String get cycleShareCopied => 'Freigabepfad des Zyklus kopiert';

  @override
  String get cycleSummaryCopied => 'Zykluszusammenfassung kopiert';

  @override
  String get copyCycleSummary => 'Zykluszusammenfassung kopieren';

  @override
  String get explanationLinkCopied => 'Erklärungslink kopiert';

  @override
  String get dailyDetails => 'Tagesdetails';

  @override
  String get noBleedingDays =>
      'Für diesen Zyklus sind keine Blutungstage erfasst.';

  @override
  String get productSettlement => 'Produktübersicht';

  @override
  String get cycleLoadFailed => 'Zyklusdetails konnten nicht geladen werden';

  @override
  String daysAndVolume(Object days, Object volume) {
    return '$days Tage · ${volume}mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'Farbe $color · Gerinnsel $clot · Symptome $symptoms';
  }

  @override
  String get notRecorded => 'Nicht erfasst';

  @override
  String get level => 'Stufe';

  @override
  String get distribution => 'Verteilung';

  @override
  String get color => 'Farbe';

  @override
  String get clot => 'Gerinnsel';

  @override
  String get distributionAbnormal => 'Verteilung auffällig';

  @override
  String get colorAbnormal => 'Farbe auffällig';

  @override
  String get clotAbnormal => 'Gerinnsel auffällig';

  @override
  String get trendStable => 'Der Gesamttrend ist stabil';

  @override
  String summaryHighlights(Object highlights) {
    return 'Auffälligkeiten: $highlights';
  }

  @override
  String get encyclopediaTitle => 'Lexikon';

  @override
  String get encyclopediaSubtitle =>
      'Menge, Risiken und Veränderungen verstehen.';

  @override
  String get encyclopediaNote => 'GESUNDHEITSHINWEIS';

  @override
  String get encyclopediaHeroTitle => 'Blutungsmenge verständlich machen';

  @override
  String get encyclopediaHeroBody =>
      'Die Blutungsmenge lässt sich verstehen und abschätzen. Sie ist ein echtes Gesundheitssignal.';

  @override
  String get copiedLink => 'Link kopiert';

  @override
  String get collapse => 'Einklappen';

  @override
  String get expand => 'Ausklappen';

  @override
  String get keyPoints => 'Das Wichtigste';

  @override
  String get redFlags => 'Warnzeichen';

  @override
  String get kbVitalTag => 'Tracking';

  @override
  String get kbVitalTitle => 'Die Menstruation ist ein Vitalzeichen';

  @override
  String get kbVitalLead =>
      'Zykluslänge, Blutungsmenge, Farbe, Schmerzen und Blutungsmuster sagen etwas aus.';

  @override
  String get kbVitalBody1 =>
      'Sieh jede Periode als monatlichen Gesundheits-Schnappschuss, um starke Blutungen, Anämierisiko oder anhaltende Schmerzen früher zu erkennen.';

  @override
  String get kbVitalBody2 =>
      'Regelmäßige Einträge machen aus vagen Beschwerden vergleichbare Daten, die du mit deiner Ärztin oder deinem Arzt besprechen kannst.';

  @override
  String get kbVitalBullet1 =>
      'Veränderungen festhalten und klar sehen, ganz ohne Sorge';

  @override
  String get kbVitalBullet2 =>
      'Muster sind wichtiger als ein einzelner ungewöhnlicher Tag';

  @override
  String get kbVitalBullet3 =>
      'Klare Beschreibungen helfen bei besseren Entscheidungen';

  @override
  String get kbNormalTag => 'Grundlagen';

  @override
  String get kbNormalTitle =>
      'Den üblichen Bereich kennen, um Veränderungen zu erkennen';

  @override
  String get kbNormalLead =>
      'Bei der Periode geht es um mehr als nur darum, ob sie kommt.';

  @override
  String get kbNormalBody =>
      'Betrachte Zeitpunkt, Dauer, Menge, Gerinnsel, Farbe und Schmerzen zusammen. Plötzliche Veränderungen verdienen Aufmerksamkeit.';

  @override
  String get kbNormalBullet1 =>
      'Zyklen von 21–35 Tagen sind üblich; entscheidend ist dein eigenes Muster';

  @override
  String get kbNormalBullet2 =>
      'Die Periode dauert meist 3–7 Tage; Blutungen über mehr als 8 Tage gelten als verlängert und sollten beachtet werden';

  @override
  String get kbNormalBullet3 =>
      '20–80 mL pro Zyklus sind üblich; deutlich mehr kann auf ein Risiko hinweisen';

  @override
  String get kbNormalBullet4 =>
      'Häufige große Gerinnsel, Müdigkeit, Schwindel oder nächtliches Auslaufen solltest du festhalten';

  @override
  String get kbRiskTag => 'Risiko';

  @override
  String get kbRiskTitle => 'Starke Blutungen werden leicht übersehen';

  @override
  String get kbRiskLead =>
      'Eine starke Blutung ist kein Zeichen besserer Gesundheit und sollte nicht ignoriert werden.';

  @override
  String get kbRiskBody =>
      'Achte darauf, wenn du Produkte häufig wechseln musst, Schlaf oder Arbeit gestört sind oder Müdigkeit und Schwindel auftreten.';

  @override
  String get kbRiskFlag1 =>
      'Mehrere Stunden lang jede Stunde eine Binde oder einen Tampon durchbluten';

  @override
  String get kbRiskFlag2 =>
      'Nachts Produkte wechseln oder mehrere Produkte kombinieren müssen';

  @override
  String get kbRiskFlag3 =>
      'Blutungen über mehr als 7 Tage, die den Alltag beeinträchtigen';

  @override
  String get kbRiskFlag4 =>
      'Müdigkeit, Schwindel, Herzklopfen oder Kurzatmigkeit';

  @override
  String get kbTrackTag => 'Checkliste';

  @override
  String get kbTrackTitle => '6 hilfreiche Aspekte erfassen';

  @override
  String get kbTrackLead =>
      'Ein kleiner, regelmäßiger Satz an Einträgen reicht aus.';

  @override
  String get kbTrackBody =>
      'Diese Aspekte ermöglichen Trendanalysen und Risikohinweise.';

  @override
  String get kbTrackBullet1 => 'Beginn, Ende und Dauer';

  @override
  String get kbTrackBullet2 =>
      'Tägliche Menge oder Häufigkeit des Produktwechsels';

  @override
  String get kbTrackBullet3 => 'Farbe und Gerinnsel';

  @override
  String get kbTrackBullet4 => 'Schmerzstärke und Medikamente';

  @override
  String get kbTrackBullet5 => 'Blutungen außerhalb der Periode';

  @override
  String get kbTrackBullet6 => 'Veränderungen bei Energie und Schlaf';

  @override
  String get homeSubtitleActive =>
      'Täglich erfassen. Entwürfe werden automatisch gespeichert.';

  @override
  String get firstDayGuide =>
      'Zu deinem letzten Periodenbeginn gesprungen. Erfasse zuerst diesen Tag.';

  @override
  String get earliestDateReached => 'Frühestes Datum erreicht';

  @override
  String get todayReached => 'Du bist bereits bei heute';

  @override
  String deletedEvent(Object target) {
    return '$target gelöscht';
  }

  @override
  String get undo => 'Rückgängig';

  @override
  String get editEvent => 'Eintrag bearbeiten';

  @override
  String get padType => 'Bindentyp';

  @override
  String get tamponModel => 'Tampongröße';

  @override
  String get clotType => 'Art des Gerinnsels';

  @override
  String get smallClot => 'Kleines Gerinnsel';

  @override
  String get largeClot => 'Großes Gerinnsel';

  @override
  String get delete => 'Löschen';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get recordSaved => 'Eintrag gespeichert';

  @override
  String get recordSaveFailedDraftKept =>
      'Senden fehlgeschlagen. Deine Änderungen bleiben im lokalen Entwurf.';

  @override
  String get recentDays => 'Letzte 14 Tage';

  @override
  String get dateStripHint =>
      'Tippe auf ein Datum, um zu wechseln. Punkte zeigen die Farbe, Zahlen die Menge.';

  @override
  String get previousDay => 'Vorheriger Tag';

  @override
  String get nextDay => 'Nächster Tag';

  @override
  String get today => 'Heute';

  @override
  String get switching => 'Wechsle';

  @override
  String get todayLimit => 'Heute erreicht';

  @override
  String get markColorAndClots => 'Farbe und Gerinnsel markieren';

  @override
  String get colorAndSymptoms => 'Farbe und Symptome';

  @override
  String get addSmallClot => '+ Kleines Gerinnsel';

  @override
  String get addLargeClot => '+ Großes Gerinnsel';

  @override
  String get recordedItems => 'Erfasste Einträge';

  @override
  String get todayRecords => 'Heutige Einträge';

  @override
  String get noRecordsToday => 'Heute noch keine Einträge.';

  @override
  String get saveRecord => 'Eintrag speichern';

  @override
  String get synced => 'Synchronisiert';

  @override
  String symptomEvent(Object name) {
    return 'Symptom · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'Binde · $type · ${volume}mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'Tampon · $model · ${volume}mL';
  }

  @override
  String quotedEvent(Object name) {
    return '„$name“';
  }

  @override
  String get symptom => 'Symptom';

  @override
  String get padRecord => 'Binden-Eintrag';

  @override
  String get tamponRecord => 'Tampon-Eintrag';

  @override
  String get colorPink => 'Rosa';

  @override
  String get colorRed => 'Rot';

  @override
  String get colorRust => 'Rostrot';

  @override
  String get colorDark => 'Dunkelrot';

  @override
  String get colorBrown => 'Braun';

  @override
  String get draftPending => 'Entwurf ausstehend';

  @override
  String todayTotal(Object volume) {
    return 'Heute gesamt ${volume}mL';
  }

  @override
  String get realtimeVolumeHidden => 'Aktuelle Menge ausgeblendet';

  @override
  String get clotEstimate => 'Gerinnsel-Schätzung';

  @override
  String get syncing => 'Synchronisiere';

  @override
  String draftSavedAt(Object time) {
    return 'Entwurf gespeichert $time';
  }

  @override
  String syncedAt(Object time) {
    return 'Synchronisiert $time';
  }

  @override
  String get cloudRecord => 'Cloud-Eintrag';

  @override
  String get quickInput => 'Schnell hinzufügen';

  @override
  String get additionalInput => 'Mehr hinzufügen';

  @override
  String get precisionInputHint =>
      'Ziehen, um einen genauen mL-Wert zu wählen.';

  @override
  String get quickInputHint =>
      'Tippe auf eine Vorgabe, um schnell hinzuzufügen.';

  @override
  String addVolume(Object volume) {
    return '${volume}mL hinzufügen';
  }

  @override
  String get tapToAdd => 'Tippen zum Hinzufügen';

  @override
  String get reviewBeforeSubmit => 'Vor dem Senden prüfen';

  @override
  String get submitAndStart => 'Senden und Tracking starten';

  @override
  String completedProgress(Object current, Object total) {
    return '$current/$total erledigt';
  }

  @override
  String get previousQuestion => 'Zurück';

  @override
  String get skip => 'Überspringen';

  @override
  String get nextQuestion => 'Weiter';

  @override
  String get submittingShort => 'Wird gesendet';

  @override
  String get searchAndSelect => 'Suchen und auswählen';

  @override
  String get uncertain => 'Nicht sicher';

  @override
  String get uncertainOrForgot => 'Nicht sicher / weiß ich nicht mehr';

  @override
  String get preferNotToSay => 'Keine Angabe';

  @override
  String get selectDate => 'Datum wählen';

  @override
  String get exactDate => 'Genaues Datum';

  @override
  String get yearMonthOnly => 'Nur Jahr und Monat';

  @override
  String get year => 'Jahr';

  @override
  String get month => 'Monat';

  @override
  String get analysisSubtitleActive =>
      'Risiken und Zyklusveränderungen im Blick.';

  @override
  String loadFailedWithError(Object error) {
    return 'Laden fehlgeschlagen: $error';
  }

  @override
  String get priorityRisks => 'Wichtige Risiken';

  @override
  String get allCycles => 'Alle Zyklen';

  @override
  String get cycles => 'Zyklen';

  @override
  String get noCycles => 'Noch keine Zyklen für eine Analyse verfügbar.';

  @override
  String get moreCycles => 'Weitere Zyklen';

  @override
  String get riskLinkCopied => 'Quellenlink kopiert';

  @override
  String get sharing => 'Wird geteilt...';

  @override
  String get share => 'Teilen';

  @override
  String get scoreUnit => 'Pkt.';

  @override
  String get regularity => 'Regelmäßigkeit';

  @override
  String get recentCycle => 'Letzter Zyklus';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · $days Tage · ${volume}mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · $days Tage Abstand';
  }

  @override
  String get sourceAcogVital =>
      'ACOG: Der Menstruationszyklus als Vitalzeichen';

  @override
  String get sourceMayoCycle =>
      'Mayo Clinic: Grundlagen des Menstruationszyklus';

  @override
  String get sourceCdcHeavy => 'CDC: Starke Menstruationsblutung';

  @override
  String get sourceNhsHeavy => 'NHS: Starke Periode';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic: Starke Menstruationsblutung';

  @override
  String get sourceWhoEndometriosis => 'WHO: Endometriose';

  @override
  String get ritualRecordSavedTitle => 'Erfasst';

  @override
  String get ritualRecordSavedBody =>
      'Deine heutigen Körperdaten sind sicher gespeichert.';

  @override
  String get ritualFirstRecordTitle => 'Dein erster Eintrag';

  @override
  String get ritualFirstRecordBody =>
      'Hier beginnen deine Körperdaten. Bleib dran, dann werden Muster sichtbar.';

  @override
  String get ritualOnboardingTitle => 'Dein Körperprofil ist bereit';

  @override
  String get ritualOnboardingBody =>
      'Ab jetzt hilft dir jeder Eintrag, dich ein bisschen besser zu verstehen.';

  @override
  String get suggestEntry => 'Idee vorschlagen';

  @override
  String get suggestBody =>
      'Fühlt sich etwas nicht stimmig an, oder wünschst du dir eine Funktion? Das Team liest jede Nachricht.';

  @override
  String get suggestHint =>
      'Beschreib deine Idee oder das Problem, auf das du gestoßen bist…';

  @override
  String get suggestSend => 'Senden';

  @override
  String get suggestThanks =>
      'Dein Vorschlag ist beim Team angekommen. Wir lesen jeden einzelnen.';

  @override
  String get suggestFailed =>
      'Senden hat nicht geklappt. Bitte versuch es noch einmal.';
}
