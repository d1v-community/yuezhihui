// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline =>
      'Autentificare cu cod pe email, chestionar inițial și înregistrare zilnică.';

  @override
  String get connecting => 'Se conectează...';

  @override
  String get continueAction => 'Continuă';

  @override
  String get login => 'Autentificare';

  @override
  String get logout => 'Deconectare';

  @override
  String get email => 'Email';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'Trimite codul';

  @override
  String get verificationCode => 'Cod de verificare';

  @override
  String get verifyAndLogin => 'Verifică și autentifică-te';

  @override
  String get resendCode => 'Retrimite';

  @override
  String get verifyEmail => 'Verifică emailul';

  @override
  String get enterEmail => 'Introdu emailul';

  @override
  String get editEmail => 'Modifică';

  @override
  String get clearEmail => 'Șterge emailul';

  @override
  String get enterCode => 'Introdu codul de verificare';

  @override
  String get codePlaceholder => 'Introdu codul de 6 cifre';

  @override
  String get pasteCode => 'Lipește codul';

  @override
  String get resendAvailable => 'Poți retrimite codul';

  @override
  String resendCountdown(int seconds) {
    return 'Retrimite în $seconds s';
  }

  @override
  String get devCode => 'Cod de verificare (mod dezvoltare)';

  @override
  String get codeCopied => 'Codul a fost copiat';

  @override
  String get copyCode => 'Copiază codul';

  @override
  String get fillAndLogin => 'Completează și autentifică-te';

  @override
  String get browseEncyclopedia => 'Explorează enciclopedia';

  @override
  String get codeResent => 'A fost trimis un nou cod de verificare';

  @override
  String get clipboardCodeMissing => 'Clipboardul nu conține un cod de 6 cifre';

  @override
  String get emailCodeLogin => 'Autentificare cu cod pe email';

  @override
  String get codeSentDescription =>
      'Un cod de verificare de 6 cifre a fost trimis pe emailul tău.';

  @override
  String get verificationStep => 'Verificare';

  @override
  String get sendCodeFailed =>
      'Codul de verificare nu a putut fi trimis. Încearcă din nou.';

  @override
  String get invalidOrExpiredCode =>
      'Codul de verificare nu este valid sau a expirat.';

  @override
  String get loginFailed => 'Autentificarea nu a reușit. Încearcă din nou.';

  @override
  String get unexpectedError => 'Ceva nu a mers bine. Încearcă din nou.';

  @override
  String get codeSentHint => 'Un cod a fost trimis la acest email.';

  @override
  String get marketingHint => 'Nu trimitem emailuri de marketing.';

  @override
  String get invalidEmail => 'Introdu o adresă de email validă.';

  @override
  String get invalidCode => 'Introdu codul de 6 cifre.';

  @override
  String get loadFailed => 'Încărcarea nu a reușit. Încearcă din nou.';

  @override
  String get homeTab => 'Zilnic';

  @override
  String get analysisTab => 'Analiză';

  @override
  String get encyclopediaTab => 'Enciclopedie';

  @override
  String get settingsTab => 'Setări';

  @override
  String get homeTitle => 'Înregistrare zilnică';

  @override
  String get homeSubtitle =>
      'Păstrează cardurile ușoare și fundalul delicat din aplicația Taro.';

  @override
  String get openOnboarding => 'Continuă chestionarul';

  @override
  String get viewAnalysis => 'Vezi analiza';

  @override
  String get todaySummary => 'Azi';

  @override
  String get signedInAs => 'Conectată ca';

  @override
  String get analysisTitle => 'Analiză';

  @override
  String get analysisSubtitle =>
      'Înregistrările sunt grupate în cicluri, cu indicii despre tendințe și riscuri.';

  @override
  String get startAnalysis => 'Începe analiza';

  @override
  String get healthScore => 'Scor de sănătate';

  @override
  String get cycleCount => 'Număr de cicluri';

  @override
  String get trend => 'Tendință';

  @override
  String get settingsTitle => 'Setări';

  @override
  String get settingsSubtitle =>
      'Cont, confidențialitate și preferințe de înregistrare.';

  @override
  String get signedInAccount => 'Cont conectat';

  @override
  String get accountSection => 'Cont';

  @override
  String get privacyLanguageSection => 'Confidențialitate și limbă';

  @override
  String get recordDisplaySection => 'Afișarea înregistrărilor';

  @override
  String get supportFeedbackSection => 'Asistență și feedback';

  @override
  String get nickname => 'Pseudonim';

  @override
  String get nicknameSaved => 'Pseudonimul a fost salvat';

  @override
  String get saving => 'Se salvează...';

  @override
  String get saveNickname => 'Salvează pseudonimul';

  @override
  String get tamponHabit => 'Folosesc tampoane';

  @override
  String get tamponHabitHint =>
      'Se sincronizează cu contul și stabilește dacă tampoanele apar pe pagina principală';

  @override
  String get showTamponRecords => 'Afișează tampoanele';

  @override
  String get hideTamponRecords => 'Ascunde tampoanele';

  @override
  String researchConsent(Object status) {
    return 'Consimțământ pentru cercetare: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'Stare consimțământ pentru cercetare: $status';
  }

  @override
  String get consentAgreed => 'Acordat';

  @override
  String get consentDeclined => 'Refuzat';

  @override
  String get consentNotSet => 'Necompletat';

  @override
  String get consentUnavailable => 'Indisponibil';

  @override
  String get editResearchConsent => 'Modifică consimțământul pentru cercetare';

  @override
  String get savingPreferences => 'Se salvează preferințele...';

  @override
  String get preferencesSaveFailed =>
      'Salvarea nu a reușit. Setările anterioare au fost restaurate.';

  @override
  String get displaySettingsSaved => 'Setările de afișare au fost salvate';

  @override
  String get inputModeSaved => 'Metoda de introducere a fost salvată';

  @override
  String get showPadModule => 'Afișează absorbantele';

  @override
  String get showPadModuleHint =>
      'Afectează doar pagina principală, nu și înregistrările salvate';

  @override
  String get showRealtimeBleeding =>
      'Afișează cantitatea de sângerare în timp real';

  @override
  String get showRealtimeBleedingHint =>
      'Ascunde doar rezumatul, fără să afecteze înregistrările sau analiza';

  @override
  String get inputMode => 'Mod de introducere';

  @override
  String get inputModeHint =>
      'Modul precis folosește un cursor pentru cantitatea de sângerare. Modul rapid folosește butoane de adăugare.';

  @override
  String get padPrecisionMode => 'Mod precis pentru absorbante';

  @override
  String get tamponPrecisionMode => 'Mod precis pentru tampoane';

  @override
  String get dragSliderInput => 'Trage cursorul pentru a înregistra';

  @override
  String get quickButtonInput => 'Atinge un buton pentru adăugare rapidă';

  @override
  String get padPrecisionPreview =>
      'Previzualizare mod precis pentru absorbante';

  @override
  String get tamponPrecisionPreview =>
      'Previzualizare mod precis pentru tampoane';

  @override
  String get previewSpecifications => 'Vezi dimensiunile și cantitățile';

  @override
  String get previewTamponHeight => 'Vezi modelele și nivelul de îmbibare';

  @override
  String get previewEnabledEffect => 'Vezi cum va arăta';

  @override
  String get padPreviewTitle => 'Absorbant · Previzualizare mod precis';

  @override
  String get tamponPreviewTitle => 'Tampon · Previzualizare mod precis';

  @override
  String get precisionEnabledCaption =>
      'Introducerea precisă este activată. Pagina principală folosește aceleași dimensiuni și același cursor.';

  @override
  String get tamponPrecisionEnabledCaption =>
      'Introducerea precisă este activată. Nivelul de îmbibare se schimbă în funcție de cantitate.';

  @override
  String get quickModeCaption =>
      'Modul rapid este activ. Activează modul precis pentru a introduce cu cursorul pe pagina principală.';

  @override
  String get padUnit => 'mL / absorbant';

  @override
  String get tamponUnit => 'mL / tampon';

  @override
  String get padLiner => 'Absorbant zilnic';

  @override
  String get padDay => 'De zi';

  @override
  String get padNight => 'De noapte';

  @override
  String get padPants => 'Chiloți menstruali';

  @override
  String get tamponMini => 'Mini';

  @override
  String get tamponRegular => 'Normal';

  @override
  String get tamponLarge => 'Super';

  @override
  String get tamponSuper => 'Super Plus';

  @override
  String get pad => 'Absorbant';

  @override
  String get tampon => 'Tampon';

  @override
  String bleedingVolume(Object volume) {
    return 'Cantitate $volume';
  }

  @override
  String get volumeLow => 'Redusă';

  @override
  String get volumeMedium => 'Medie';

  @override
  String get volumeHigh => 'Abundentă';

  @override
  String get preview => 'Previzualizare';

  @override
  String get done => 'Gata';

  @override
  String get submitFeedback => 'Trimite feedback';

  @override
  String get deleteAccount => 'Șterge contul';

  @override
  String get deleteAccountDescription =>
      'Ștergerea contului te deconectează imediat. Dacă te înregistrezi din nou cu același email, se va crea un cont nou, iar datele actuale nu vor fi restaurate.';

  @override
  String get confirmCurrentEmail =>
      'Introdu emailul actual pentru a confirma ștergerea:';

  @override
  String get confirmEmail => 'Confirmă emailul';

  @override
  String get deletingAccountState =>
      'Se șterge contul și se închide sesiunea curentă...';

  @override
  String get cancel => 'Anulează';

  @override
  String get deleting => 'Se șterge...';

  @override
  String get confirmDelete => 'Confirmă ștergerea';

  @override
  String get confirmDeleteEmailError =>
      'Introdu emailul cu care ești conectată pentru a confirma ștergerea';

  @override
  String get accountDeleted =>
      'Contul a fost șters. O nouă înregistrare va crea un cont nou.';

  @override
  String get guestBanner =>
      'Mod vizitator: enciclopedia este disponibilă, dar înregistrarea și analiza necesită autentificare.';

  @override
  String get goToLogin => 'Autentificare';

  @override
  String get continueAfterLogin => 'Continuă după autentificare';

  @override
  String get loginRequired => 'Autentifică-te pentru a folosi această funcție.';

  @override
  String get loginBenefitDescription =>
      'Autentifică-te pentru a salva înregistrările zilnice, a vedea analiza și a sincroniza datele pe toate dispozitivele.';

  @override
  String get loginBenefitRecords => 'Înregistrările tale, în siguranță';

  @override
  String get loginBenefitAnalysis => 'Analiză automată a ciclurilor';

  @override
  String get loginBenefitSync => 'Sincronizare pe toate dispozitivele';

  @override
  String get browseFirst => 'Mai întâi explorez';

  @override
  String get language => 'Limbă';

  @override
  String get languageSystem => 'Ca sistemul';

  @override
  String get languageZh => 'Chineză';

  @override
  String get languageEn => 'English';

  @override
  String get apiBaseUrl => 'Adresă API';

  @override
  String get copyTokenHint =>
      'Clientul Flutter folosește autentificare cu Bearer token și nu depinde de cookie-uri.';

  @override
  String get loggedOut => 'Te-ai deconectat';

  @override
  String get onboardingTitle => 'Chestionar inițial';

  @override
  String get onboardingSubtitle =>
      'Depozitul are deja API-uri complete pentru chestionar. Flutter păstrează deocamdată o pagină provizorie, care poate urma apoi fluxul Taro.';

  @override
  String get goToHome => 'Mergi la pagina principală';

  @override
  String get unknown => 'Necompletat';

  @override
  String get authenticated => 'Conectată';

  @override
  String get notAuthenticated => 'Neconectată';

  @override
  String get useTampon => 'Activează modulul pentru tampoane';

  @override
  String get refresh => 'Reîmprospătează';

  @override
  String get loading => 'Se încarcă...';

  @override
  String get retry => 'Reîncearcă';

  @override
  String get guestGateTitle => 'Este necesară autentificarea';

  @override
  String get guestGateDescription =>
      'Enciclopedia este publică. Înregistrarea, analiza și setările necesită autentificare.';

  @override
  String get backToEncyclopedia => 'Înapoi la enciclopedie';

  @override
  String get feedbackTitle => 'Feedback';

  @override
  String get feedbackType => 'Tipul problemei';

  @override
  String get feedbackBug => 'Eroare';

  @override
  String get feedbackExperience => 'Ușurință în utilizare';

  @override
  String get feedbackFeature => 'Sugestie de funcție';

  @override
  String get feedbackContent => 'Conținut';

  @override
  String get feedbackOther => 'Altele';

  @override
  String get feedbackSubmitted => 'Trimis';

  @override
  String get feedbackDraftRestored => 'Ciorna anterioară a fost restaurată';

  @override
  String get feedbackDraftHint => 'Ciorna se salvează automat';

  @override
  String feedbackDraftSaved(Object time) {
    return 'Ciornă salvată $time';
  }

  @override
  String get feedbackDescription => 'Descriere';

  @override
  String get feedbackDescriptionHint =>
      'Descrie ce ai făcut, ce te așteptai și ce ai văzut';

  @override
  String get feedbackSpecificHint => 'Detaliile ne ajută să investigăm';

  @override
  String get feedbackMinimumHint => 'Introdu cel puțin 5 caractere';

  @override
  String get feedbackContact => 'Contact (opțional)';

  @override
  String get feedbackContactHint => 'Email / aplicație de mesagerie / telefon';

  @override
  String get submitting => 'Se trimite...';

  @override
  String get cycleDetail => 'Detaliile ciclului';

  @override
  String get cycleShareCopied => 'Linkul ciclului a fost copiat';

  @override
  String get cycleSummaryCopied => 'Rezumatul ciclului a fost copiat';

  @override
  String get copyCycleSummary => 'Copiază rezumatul ciclului';

  @override
  String get explanationLinkCopied => 'Linkul explicativ a fost copiat';

  @override
  String get dailyDetails => 'Detalii zilnice';

  @override
  String get noBleedingDays =>
      'Nu există zile de sângerare înregistrate pentru acest ciclu.';

  @override
  String get productSettlement => 'Rezumat produse';

  @override
  String get cycleLoadFailed => 'Detaliile ciclului nu au putut fi încărcate';

  @override
  String daysAndVolume(Object days, Object volume) {
    return 'Zile: $days · $volume mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'Culoare: $color · cheaguri: $clot · simptome: $symptoms';
  }

  @override
  String get notRecorded => 'Neînregistrat';

  @override
  String get level => 'Nivel';

  @override
  String get distribution => 'Distribuție';

  @override
  String get color => 'Culoare';

  @override
  String get clot => 'Cheaguri';

  @override
  String get distributionAbnormal => 'Abatere în distribuție';

  @override
  String get colorAbnormal => 'Abatere de culoare';

  @override
  String get clotAbnormal => 'Abatere la cheaguri';

  @override
  String get trendStable => 'Tendința generală este stabilă';

  @override
  String summaryHighlights(Object highlights) {
    return 'Aspecte principale: $highlights';
  }

  @override
  String get encyclopediaTitle => 'Enciclopedie';

  @override
  String get encyclopediaSubtitle =>
      'Înțelege cantitatea, riscurile și schimbările.';

  @override
  String get encyclopediaNote => 'NOTĂ DE SĂNĂTATE';

  @override
  String get encyclopediaHeroTitle => 'Cantitatea menstruației, pe înțeles';

  @override
  String get encyclopediaHeroBody =>
      'Cantitatea fluxului poate fi înțeleasă și estimată. Este un semnal real de sănătate.';

  @override
  String get copiedLink => 'Linkul a fost copiat';

  @override
  String get collapse => 'Restrânge';

  @override
  String get expand => 'Extinde';

  @override
  String get keyPoints => 'Puncte-cheie';

  @override
  String get redFlags => 'Semnale de alarmă';

  @override
  String get kbVitalTag => 'Monitorizare';

  @override
  String get kbVitalTitle => 'Menstruația este un semn vital';

  @override
  String get kbVitalLead =>
      'Momentul ciclului, cantitatea, culoarea, durerea și tiparul sângerării transmit toate semnale.';

  @override
  String get kbVitalBody1 =>
      'Privește fiecare menstruație ca pe o imagine lunară a sănătății, ca să observi mai devreme sângerările abundente, riscul de anemie sau durerea persistentă.';

  @override
  String get kbVitalBody2 =>
      'Înregistrările constante transformă simptomele vagi în date comparabile pe care le poți discuta cu medicul.';

  @override
  String get kbVitalBullet1 =>
      'Urmărește schimbările ca să le vezi limpede, fără griji';

  @override
  String get kbVitalBullet2 =>
      'Tiparele contează mai mult decât o singură zi neobișnuită';

  @override
  String get kbVitalBullet3 => 'Descrierile clare susțin decizii mai bune';

  @override
  String get kbNormalTag => 'Noțiuni de bază';

  @override
  String get kbNormalTitle =>
      'Cunoaște intervalul obișnuit ca să observi schimbările';

  @override
  String get kbNormalLead =>
      'Menstruația înseamnă mai mult decât faptul că vine sau nu.';

  @override
  String get kbNormalBody =>
      'Analizează împreună momentul, durata, cantitatea, cheagurile, culoarea și durerea. Schimbările bruște merită atenție.';

  @override
  String get kbNormalBullet1 =>
      'Ciclurile de 21–35 de zile sunt frecvente; contează tiparul tău propriu';

  @override
  String get kbNormalBullet2 =>
      'Menstruația durează de obicei 3–7 zile; sângerarea de peste 8 zile este prelungită și necesită atenție';

  @override
  String get kbNormalBullet3 =>
      '20–80 mL pe ciclu este obișnuit; mult mai mult poate semnala un risc';

  @override
  String get kbNormalBullet4 =>
      'Cheagurile mari frecvente, oboseala, amețeala sau scurgerile din timpul nopții merită notate';

  @override
  String get kbRiskTag => 'Risc';

  @override
  String get kbRiskTitle => 'Sângerarea abundentă e ușor de trecut cu vederea';

  @override
  String get kbRiskLead =>
      'Un flux abundent nu este semn de sănătate mai bună și nu trebuie ignorat.';

  @override
  String get kbRiskBody =>
      'Fii atentă dacă trebuie să schimbi des produsele, dacă îți sunt afectate somnul sau munca ori dacă apar oboseala și amețeala.';

  @override
  String get kbRiskFlag1 =>
      'Un absorbant sau tampon îmbibat în fiecare oră, timp de mai multe ore';

  @override
  String get kbRiskFlag2 =>
      'Schimbarea produselor în timpul nopții sau folosirea mai multor produse simultan';

  @override
  String get kbRiskFlag3 =>
      'Sângerare peste 7 zile care îți perturbă viața de zi cu zi';

  @override
  String get kbRiskFlag4 =>
      'Oboseală, amețeală, palpitații sau dificultăți de respirație';

  @override
  String get kbTrackTag => 'Listă de verificare';

  @override
  String get kbTrackTitle => 'Urmărește 6 aspecte utile';

  @override
  String get kbTrackLead =>
      'Un set mic, dar constant, de înregistrări este suficient.';

  @override
  String get kbTrackBody =>
      'Aceste aspecte susțin analiza tendințelor și alertele de risc.';

  @override
  String get kbTrackBullet1 => 'Data de început, data de sfârșit și durata';

  @override
  String get kbTrackBullet2 =>
      'Cantitatea zilnică sau frecvența schimbării produselor';

  @override
  String get kbTrackBullet3 => 'Culoarea și cheagurile';

  @override
  String get kbTrackBullet4 => 'Intensitatea durerii și medicamentele luate';

  @override
  String get kbTrackBullet5 => 'Sângerarea în afara menstruației';

  @override
  String get kbTrackBullet6 => 'Schimbările de energie și somn';

  @override
  String get homeSubtitleActive =>
      'Înregistrează zilnic. Ciornele se salvează automat.';

  @override
  String get firstDayGuide =>
      'Te-am dus la cea mai recentă dată de început. Înregistrează mai întâi această zi.';

  @override
  String get earliestDateReached => 'Ai ajuns la cea mai veche dată';

  @override
  String get todayReached => 'Ești deja la ziua de azi';

  @override
  String deletedEvent(Object target) {
    return 'S-a șters: $target';
  }

  @override
  String get undo => 'Anulează';

  @override
  String get editEvent => 'Editează înregistrarea';

  @override
  String get padType => 'Tip de absorbant';

  @override
  String get tamponModel => 'Tip de tampon';

  @override
  String get clotType => 'Tip de cheag';

  @override
  String get smallClot => 'Cheag mic';

  @override
  String get largeClot => 'Cheag mare';

  @override
  String get delete => 'Șterge';

  @override
  String get saveChanges => 'Salvează modificările';

  @override
  String get recordSaved => 'Înregistrarea a fost salvată';

  @override
  String get recordSaveFailedDraftKept =>
      'Trimiterea nu a reușit. Modificările rămân în ciorna locală.';

  @override
  String get recentDays => 'Ultimele 14 zile';

  @override
  String get dateStripHint =>
      'Atinge o dată pentru a comuta. Punctele arată culoarea; numerele arată cantitatea.';

  @override
  String get previousDay => 'Ziua anterioară';

  @override
  String get nextDay => 'Ziua următoare';

  @override
  String get today => 'Azi';

  @override
  String get switching => 'Se comută';

  @override
  String get todayLimit => 'Ai ajuns la azi';

  @override
  String get markColorAndClots => 'Marchează culoarea și cheagurile';

  @override
  String get colorAndSymptoms => 'Culoare și simptome';

  @override
  String get addSmallClot => '+ Cheag mic';

  @override
  String get addLargeClot => '+ Cheag mare';

  @override
  String get recordedItems => 'Elemente înregistrate';

  @override
  String get todayRecords => 'Înregistrările de azi';

  @override
  String get noRecordsToday => 'Nicio înregistrare azi deocamdată.';

  @override
  String get saveRecord => 'Salvează înregistrarea';

  @override
  String get synced => 'Sincronizat';

  @override
  String symptomEvent(Object name) {
    return 'Simptom · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'Absorbant · $type · $volume mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'Tampon · $model · $volume mL';
  }

  @override
  String quotedEvent(Object name) {
    return '„$name”';
  }

  @override
  String get symptom => 'Simptom';

  @override
  String get padRecord => 'Înregistrare absorbant';

  @override
  String get tamponRecord => 'Înregistrare tampon';

  @override
  String get colorPink => 'Roz';

  @override
  String get colorRed => 'Roșu';

  @override
  String get colorRust => 'Ruginiu';

  @override
  String get colorDark => 'Roșu închis';

  @override
  String get colorBrown => 'Maro';

  @override
  String get draftPending => 'Ciornă netrimisă';

  @override
  String todayTotal(Object volume) {
    return 'Total azi: $volume mL';
  }

  @override
  String get realtimeVolumeHidden => 'Cantitatea în timp real este ascunsă';

  @override
  String get clotEstimate => 'Estimare cheaguri';

  @override
  String get syncing => 'Se sincronizează';

  @override
  String draftSavedAt(Object time) {
    return 'Ciornă salvată $time';
  }

  @override
  String syncedAt(Object time) {
    return 'Sincronizat $time';
  }

  @override
  String get cloudRecord => 'Înregistrare în cloud';

  @override
  String get quickInput => 'Adăugare rapidă';

  @override
  String get additionalInput => 'Adaugă mai mult';

  @override
  String get precisionInputHint =>
      'Trage pentru a alege o valoare exactă în mL.';

  @override
  String get quickInputHint =>
      'Atinge o valoare predefinită pentru adăugare rapidă.';

  @override
  String addVolume(Object volume) {
    return 'Adaugă $volume mL';
  }

  @override
  String get tapToAdd => 'Atinge pentru a adăuga';

  @override
  String get reviewBeforeSubmit => 'Verifică înainte de trimitere';

  @override
  String get submitAndStart => 'Trimite și începe înregistrarea';

  @override
  String completedProgress(Object current, Object total) {
    return 'Completat $current/$total';
  }

  @override
  String get previousQuestion => 'Înapoi';

  @override
  String get skip => 'Omite';

  @override
  String get nextQuestion => 'Înainte';

  @override
  String get submittingShort => 'Se trimite';

  @override
  String get searchAndSelect => 'Caută și selectează';

  @override
  String get uncertain => 'Nu sunt sigură';

  @override
  String get uncertainOrForgot => 'Nu sunt sigură / nu-mi amintesc';

  @override
  String get preferNotToSay => 'Prefer să nu răspund';

  @override
  String get selectDate => 'Selectează data';

  @override
  String get exactDate => 'Dată exactă';

  @override
  String get yearMonthOnly => 'Doar anul și luna';

  @override
  String get year => 'An';

  @override
  String get month => 'Lună';

  @override
  String get analysisSubtitleActive =>
      'Vezi riscurile și schimbările ciclului.';

  @override
  String loadFailedWithError(Object error) {
    return 'Încărcarea nu a reușit: $error';
  }

  @override
  String get priorityRisks => 'Riscuri prioritare';

  @override
  String get allCycles => 'Toate ciclurile';

  @override
  String get cycles => 'Cicluri';

  @override
  String get noCycles => 'Nu există încă cicluri pentru analiză.';

  @override
  String get moreCycles => 'Mai multe cicluri';

  @override
  String get riskLinkCopied => 'Linkul de referință a fost copiat';

  @override
  String get sharing => 'Se partajează...';

  @override
  String get share => 'Partajează';

  @override
  String get scoreUnit => 'pct.';

  @override
  String get regularity => 'Regularitate';

  @override
  String get recentCycle => 'Ciclul recent';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · zile: $days · $volume mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · interval, zile: $days';
  }

  @override
  String get sourceAcogVital => 'ACOG: Ciclul menstrual ca semn vital';

  @override
  String get sourceMayoCycle =>
      'Mayo Clinic: Noțiuni de bază despre ciclul menstrual';

  @override
  String get sourceCdcHeavy => 'CDC: Sângerarea menstruală abundentă';

  @override
  String get sourceNhsHeavy => 'NHS: Menstruații abundente';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic: Sângerarea menstruală abundentă';

  @override
  String get sourceWhoEndometriosis => 'OMS: Endometrioza';

  @override
  String get ritualRecordSavedTitle => 'Înregistrat';

  @override
  String get ritualRecordSavedBody =>
      'Datele de azi despre corpul tău sunt salvate în siguranță.';

  @override
  String get ritualFirstRecordTitle => 'Prima ta înregistrare';

  @override
  String get ritualFirstRecordBody =>
      'Aici încep datele despre corpul tău. Continuă și tiparele vor apărea.';

  @override
  String get ritualOnboardingTitle => 'Profilul tău este gata';

  @override
  String get ritualOnboardingBody =>
      'De acum înainte, fiecare înregistrare te ajută să te înțelegi puțin mai bine.';

  @override
  String get suggestEntry => 'Propune o idee';

  @override
  String get suggestBody =>
      'Ceva nu pare în regulă sau îți dorești o funcție nouă? Echipa citește fiecare mesaj.';

  @override
  String get suggestHint => 'Descrie ideea ta sau problema întâlnită…';

  @override
  String get suggestSend => 'Trimite';

  @override
  String get suggestThanks =>
      'Sugestia ta a ajuns la echipă. Le citim pe toate.';

  @override
  String get suggestFailed => 'Nu s-a putut trimite. Încearcă din nou.';
}
