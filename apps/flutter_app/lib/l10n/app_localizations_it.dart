// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline =>
      'Accesso via email, questionario iniziale e monitoraggio quotidiano.';

  @override
  String get connecting => 'Connessione in corso...';

  @override
  String get continueAction => 'Continua';

  @override
  String get login => 'Accedi';

  @override
  String get logout => 'Esci';

  @override
  String get email => 'Email';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'Invia codice';

  @override
  String get verificationCode => 'Codice di verifica';

  @override
  String get verifyAndLogin => 'Verifica e accedi';

  @override
  String get resendCode => 'Invia di nuovo';

  @override
  String get verifyEmail => 'Verifica email';

  @override
  String get enterEmail => 'Inserisci l\'email';

  @override
  String get editEmail => 'Modifica';

  @override
  String get clearEmail => 'Cancella email';

  @override
  String get enterCode => 'Inserisci il codice di verifica';

  @override
  String get codePlaceholder => 'Inserisci il codice a 6 cifre';

  @override
  String get pasteCode => 'Incolla codice';

  @override
  String get resendAvailable => 'Puoi inviare di nuovo il codice';

  @override
  String resendCountdown(int seconds) {
    return 'Invia di nuovo tra $seconds s';
  }

  @override
  String get devCode => 'Codice di verifica di sviluppo';

  @override
  String get codeCopied => 'Codice di verifica copiato';

  @override
  String get copyCode => 'Copia codice';

  @override
  String get fillAndLogin => 'Compila e accedi';

  @override
  String get browseEncyclopedia => 'Sfoglia l\'enciclopedia';

  @override
  String get codeResent => 'È stato inviato un nuovo codice di verifica';

  @override
  String get clipboardCodeMissing =>
      'Gli appunti non contengono un codice a 6 cifre';

  @override
  String get emailCodeLogin => 'Accedi con codice via email';

  @override
  String get codeSentDescription =>
      'Ti abbiamo inviato via email un codice di verifica a 6 cifre.';

  @override
  String get verificationStep => 'Verifica';

  @override
  String get sendCodeFailed =>
      'Impossibile inviare il codice di verifica. Riprova.';

  @override
  String get invalidOrExpiredCode =>
      'Il codice di verifica non è valido o è scaduto.';

  @override
  String get loginFailed => 'Impossibile accedere. Riprova.';

  @override
  String get unexpectedError => 'Si è verificato un errore. Riprova.';

  @override
  String get codeSentHint => 'È stato inviato un codice a questa email.';

  @override
  String get marketingHint => 'Non inviamo email promozionali.';

  @override
  String get invalidEmail => 'Inserisci un indirizzo email valido.';

  @override
  String get invalidCode => 'Inserisci il codice a 6 cifre.';

  @override
  String get loadFailed => 'Impossibile caricare. Riprova.';

  @override
  String get homeTab => 'Oggi';

  @override
  String get analysisTab => 'Analisi';

  @override
  String get encyclopediaTab => 'Enciclopedia';

  @override
  String get settingsTab => 'Impostazioni';

  @override
  String get homeTitle => 'Monitoraggio quotidiano';

  @override
  String get homeSubtitle =>
      'Mantiene il layout a schede leggere e lo sfondo tenue dell\'app Taro.';

  @override
  String get openOnboarding => 'Continua il questionario';

  @override
  String get viewAnalysis => 'Vedi analisi';

  @override
  String get todaySummary => 'Oggi';

  @override
  String get signedInAs => 'Accesso effettuato come';

  @override
  String get analysisTitle => 'Analisi';

  @override
  String get analysisSubtitle =>
      'Le registrazioni vengono raggruppate in cicli, con tendenze e avvisi di rischio.';

  @override
  String get startAnalysis => 'Avvia analisi';

  @override
  String get healthScore => 'Punteggio di salute';

  @override
  String get cycleCount => 'Numero di cicli';

  @override
  String get trend => 'Tendenza';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settingsSubtitle =>
      'Account, privacy e preferenze di registrazione.';

  @override
  String get signedInAccount => 'Account connesso';

  @override
  String get accountSection => 'Account';

  @override
  String get privacyLanguageSection => 'Privacy e lingua';

  @override
  String get recordDisplaySection => 'Visualizzazione registrazioni';

  @override
  String get supportFeedbackSection => 'Assistenza e feedback';

  @override
  String get nickname => 'Nickname';

  @override
  String get nicknameSaved => 'Nickname salvato';

  @override
  String get saving => 'Salvataggio...';

  @override
  String get saveNickname => 'Salva nickname';

  @override
  String get tamponHabit => 'Uso gli assorbenti interni';

  @override
  String get tamponHabitHint =>
      'Si sincronizza con il tuo account e decide se mostrare il monitoraggio degli assorbenti interni nella home';

  @override
  String get showTamponRecords => 'Mostra registrazioni assorbenti interni';

  @override
  String get hideTamponRecords => 'Nascondi registrazioni assorbenti interni';

  @override
  String researchConsent(Object status) {
    return 'Consenso alla ricerca: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'Stato del consenso alla ricerca: $status';
  }

  @override
  String get consentAgreed => 'Accettato';

  @override
  String get consentDeclined => 'Rifiutato';

  @override
  String get consentNotSet => 'Non impostato';

  @override
  String get consentUnavailable => 'Non disponibile';

  @override
  String get editResearchConsent => 'Modifica consenso alla ricerca';

  @override
  String get savingPreferences => 'Salvataggio preferenze...';

  @override
  String get preferencesSaveFailed =>
      'Impossibile salvare. Sono state ripristinate le impostazioni precedenti.';

  @override
  String get displaySettingsSaved => 'Impostazioni di visualizzazione salvate';

  @override
  String get inputModeSaved => 'Modalità di inserimento salvata';

  @override
  String get showPadModule => 'Mostra modulo assorbenti';

  @override
  String get showPadModuleHint =>
      'Influisce solo sulla home, non sulle registrazioni salvate';

  @override
  String get showRealtimeBleeding =>
      'Mostra il volume di sanguinamento in tempo reale';

  @override
  String get showRealtimeBleedingHint =>
      'Nasconde solo il riepilogo, senza influire su registrazioni o analisi';

  @override
  String get inputMode => 'Modalità di inserimento';

  @override
  String get inputModeHint =>
      'La modalità precisa usa un cursore per regolare il volume di sanguinamento. La modalità rapida usa pulsanti da toccare per aggiungere.';

  @override
  String get padPrecisionMode => 'Modalità precisa per assorbenti';

  @override
  String get tamponPrecisionMode => 'Modalità precisa per assorbenti interni';

  @override
  String get dragSliderInput => 'Trascina il cursore per registrare';

  @override
  String get quickButtonInput => 'Tocca un pulsante per aggiungere rapidamente';

  @override
  String get padPrecisionPreview => 'Anteprima modalità precisa per assorbenti';

  @override
  String get tamponPrecisionPreview =>
      'Anteprima modalità precisa per assorbenti interni';

  @override
  String get previewSpecifications => 'Vedi tipi e anteprima del volume';

  @override
  String get previewTamponHeight =>
      'Vedi modelli e anteprima del livello di assorbimento';

  @override
  String get previewEnabledEffect => 'Vedi l\'effetto una volta attivata';

  @override
  String get padPreviewTitle => 'Assorbente · Anteprima modalità precisa';

  @override
  String get tamponPreviewTitle =>
      'Assorbente interno · Anteprima modalità precisa';

  @override
  String get precisionEnabledCaption =>
      'L\'inserimento preciso è attivo. La home usa gli stessi tipi e cursori.';

  @override
  String get tamponPrecisionEnabledCaption =>
      'L\'inserimento preciso è attivo. Il livello di assorbimento cambia in base al volume di sanguinamento.';

  @override
  String get quickModeCaption =>
      'È attiva la modalità rapida. Attiva la modalità precisa per usare il cursore nella home.';

  @override
  String get padUnit => 'mL / assorbente';

  @override
  String get tamponUnit => 'mL / interno';

  @override
  String get padLiner => 'Salvaslip';

  @override
  String get padDay => 'Giorno';

  @override
  String get padNight => 'Notte';

  @override
  String get padPants => 'Mutandine mestruali';

  @override
  String get tamponMini => 'Mini';

  @override
  String get tamponRegular => 'Regular';

  @override
  String get tamponLarge => 'Super';

  @override
  String get tamponSuper => 'Super Plus';

  @override
  String get pad => 'Assorbente';

  @override
  String get tampon => 'Assorbente interno';

  @override
  String bleedingVolume(Object volume) {
    return 'Volume $volume';
  }

  @override
  String get volumeLow => 'Basso';

  @override
  String get volumeMedium => 'Medio';

  @override
  String get volumeHigh => 'Alto';

  @override
  String get preview => 'Anteprima';

  @override
  String get done => 'Fine';

  @override
  String get submitFeedback => 'Invia feedback';

  @override
  String get deleteAccount => 'Elimina account';

  @override
  String get deleteAccountDescription =>
      'Eliminando l\'account uscirai subito. Se ti registri di nuovo con la stessa email verrà creato un nuovo account e i dati attuali non saranno ripristinati.';

  @override
  String get confirmCurrentEmail =>
      'Inserisci la tua email attuale per confermare l\'eliminazione:';

  @override
  String get confirmEmail => 'Conferma email';

  @override
  String get deletingAccountState =>
      'Eliminazione dell\'account e chiusura della sessione corrente...';

  @override
  String get cancel => 'Annulla';

  @override
  String get deleting => 'Eliminazione...';

  @override
  String get confirmDelete => 'Conferma eliminazione';

  @override
  String get confirmDeleteEmailError =>
      'Inserisci l\'email dell\'account connesso per confermare l\'eliminazione';

  @override
  String get accountDeleted =>
      'Account eliminato. Una nuova registrazione creerà un nuovo account.';

  @override
  String get guestBanner =>
      'Modalità ospite: l\'enciclopedia è disponibile, ma monitoraggio e analisi richiedono l\'accesso.';

  @override
  String get goToLogin => 'Accedi';

  @override
  String get continueAfterLogin => 'Continua dopo l\'accesso';

  @override
  String get loginRequired => 'Accedi per usare questa funzione.';

  @override
  String get loginBenefitDescription =>
      'Accedi per salvare le registrazioni quotidiane, vedere le analisi e sincronizzare i dati tra dispositivi.';

  @override
  String get loginBenefitRecords => 'Registrazioni sempre al sicuro';

  @override
  String get loginBenefitAnalysis => 'Analisi del ciclo automatica';

  @override
  String get loginBenefitSync => 'Sincronizzazione tra dispositivi';

  @override
  String get browseFirst => 'Prima dai un\'occhiata';

  @override
  String get language => 'Lingua';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get languageZh => 'Cinese';

  @override
  String get languageEn => 'Inglese';

  @override
  String get apiBaseUrl => 'URL base dell\'API';

  @override
  String get copyTokenHint =>
      'Il client Flutter usa l\'autenticazione con token Bearer e non dipende dai cookie.';

  @override
  String get loggedOut => 'Disconnessa';

  @override
  String get onboardingTitle => 'Questionario iniziale';

  @override
  String get onboardingSubtitle =>
      'Il repository dispone già delle API complete del questionario. Flutter mantiene prima una pagina provvisoria e poi potrà seguire il flusso Taro.';

  @override
  String get goToHome => 'Vai alla home';

  @override
  String get unknown => 'Non impostato';

  @override
  String get authenticated => 'Connessa';

  @override
  String get notAuthenticated => 'Non connessa';

  @override
  String get useTampon => 'Attiva modulo assorbenti interni';

  @override
  String get refresh => 'Aggiorna';

  @override
  String get loading => 'Caricamento...';

  @override
  String get retry => 'Riprova';

  @override
  String get guestGateTitle => 'Accesso richiesto';

  @override
  String get guestGateDescription =>
      'L\'enciclopedia è pubblica. Monitoraggio, analisi e impostazioni richiedono l\'accesso.';

  @override
  String get backToEncyclopedia => 'Torna all\'enciclopedia';

  @override
  String get feedbackTitle => 'Feedback';

  @override
  String get feedbackType => 'Tipo di problema';

  @override
  String get feedbackBug => 'Bug';

  @override
  String get feedbackExperience => 'Usabilità';

  @override
  String get feedbackFeature => 'Richiesta di funzione';

  @override
  String get feedbackContent => 'Contenuti';

  @override
  String get feedbackOther => 'Altro';

  @override
  String get feedbackSubmitted => 'Inviato';

  @override
  String get feedbackDraftRestored => 'Bozza precedente ripristinata';

  @override
  String get feedbackDraftHint => 'La bozza viene salvata automaticamente';

  @override
  String feedbackDraftSaved(Object time) {
    return 'Bozza salvata $time';
  }

  @override
  String get feedbackDescription => 'Descrizione';

  @override
  String get feedbackDescriptionHint =>
      'Descrivi cosa hai fatto, cosa ti aspettavi e cosa è successo';

  @override
  String get feedbackSpecificHint =>
      'I dettagli specifici ci aiutano a indagare';

  @override
  String get feedbackMinimumHint => 'Scrivi almeno 5 caratteri';

  @override
  String get feedbackContact => 'Contatto (facoltativo)';

  @override
  String get feedbackContactHint => 'Email / WeChat / telefono';

  @override
  String get submitting => 'Invio...';

  @override
  String get cycleDetail => 'Dettagli del ciclo';

  @override
  String get cycleShareCopied => 'Percorso di condivisione del ciclo copiato';

  @override
  String get cycleSummaryCopied => 'Riepilogo del ciclo copiato';

  @override
  String get copyCycleSummary => 'Copia riepilogo del ciclo';

  @override
  String get explanationLinkCopied => 'Link esplicativo copiato';

  @override
  String get dailyDetails => 'Dettagli giornalieri';

  @override
  String get noBleedingDays =>
      'Nessun giorno di sanguinamento registrato per questo ciclo.';

  @override
  String get productSettlement => 'Riepilogo prodotti';

  @override
  String get cycleLoadFailed => 'Impossibile caricare i dettagli del ciclo';

  @override
  String daysAndVolume(Object days, Object volume) {
    return '$days giorni · $volume mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'Colore $color · coaguli $clot · sintomi $symptoms';
  }

  @override
  String get notRecorded => 'Non registrato';

  @override
  String get level => 'Livello';

  @override
  String get distribution => 'Distribuzione';

  @override
  String get color => 'Colore';

  @override
  String get clot => 'Coaguli';

  @override
  String get distributionAbnormal => 'Distribuzione atipica';

  @override
  String get colorAbnormal => 'Colore atipico';

  @override
  String get clotAbnormal => 'Coaguli atipici';

  @override
  String get trendStable => 'La tendenza generale è stabile';

  @override
  String summaryHighlights(Object highlights) {
    return 'In evidenza: $highlights';
  }

  @override
  String get encyclopediaTitle => 'Enciclopedia';

  @override
  String get encyclopediaSubtitle => 'Capire volume, rischi e cambiamenti.';

  @override
  String get encyclopediaNote => 'NOTA SALUTE';

  @override
  String get encyclopediaHeroTitle => 'Fare chiarezza sul flusso mestruale';

  @override
  String get encyclopediaHeroBody =>
      'Il volume del flusso si può capire e stimare. È un vero segnale di salute.';

  @override
  String get copiedLink => 'Link copiato';

  @override
  String get collapse => 'Comprimi';

  @override
  String get expand => 'Espandi';

  @override
  String get keyPoints => 'Punti chiave';

  @override
  String get redFlags => 'Segnali d\'allarme';

  @override
  String get kbVitalTag => 'Monitoraggio';

  @override
  String get kbVitalTitle => 'Il ciclo mestruale è un segno vitale';

  @override
  String get kbVitalLead =>
      'Durata del ciclo, volume, colore, dolore e andamento del sanguinamento sono tutti segnali.';

  @override
  String get kbVitalBody1 =>
      'Considera ogni mestruazione come un\'istantanea mensile della tua salute, per riconoscere prima un sanguinamento abbondante, il rischio di anemia o un dolore persistente.';

  @override
  String get kbVitalBody2 =>
      'Registrazioni costanti trasformano sintomi vaghi in dati confrontabili di cui puoi parlare con un medico.';

  @override
  String get kbVitalBullet1 =>
      'Monitora i cambiamenti per vederli con chiarezza, senza ansia';

  @override
  String get kbVitalBullet2 =>
      'Le tendenze contano più di un singolo giorno insolito';

  @override
  String get kbVitalBullet3 =>
      'Descrizioni chiare aiutano a prendere decisioni migliori';

  @override
  String get kbNormalTag => 'Le basi';

  @override
  String get kbNormalTitle =>
      'Conosci i valori abituali per notare i cambiamenti';

  @override
  String get kbNormalLead =>
      'Il ciclo non è solo una questione di \"arriva o non arriva\".';

  @override
  String get kbNormalBody =>
      'Osserva insieme durata del ciclo, giorni di mestruazione, volume, coaguli, colore e dolore. I cambiamenti improvvisi meritano attenzione.';

  @override
  String get kbNormalBullet1 =>
      'Cicli di 21-35 giorni sono comuni; conta il tuo andamento personale';

  @override
  String get kbNormalBullet2 =>
      'Le mestruazioni durano di solito 3-7 giorni; un sanguinamento oltre gli 8 giorni è prolungato e richiede attenzione';

  @override
  String get kbNormalBullet3 =>
      '20-80 mL per ciclo è comune; molto di più può indicare un rischio';

  @override
  String get kbNormalBullet4 =>
      'Vale la pena annotare coaguli grandi frequenti, stanchezza, capogiri o perdite notturne';

  @override
  String get kbRiskTag => 'Rischio';

  @override
  String get kbRiskTitle =>
      'Il sanguinamento abbondante è facile da sottovalutare';

  @override
  String get kbRiskLead =>
      'Un flusso abbondante non è segno di salute migliore e non va ignorato.';

  @override
  String get kbRiskBody =>
      'Presta attenzione se devi cambiare spesso il prodotto, se il sonno o il lavoro ne risentono, o se compaiono stanchezza e capogiri.';

  @override
  String get kbRiskFlag1 =>
      'Inzuppare un assorbente o un interno ogni ora per diverse ore';

  @override
  String get kbRiskFlag2 =>
      'Doversi cambiare di notte o usare più prodotti insieme';

  @override
  String get kbRiskFlag3 =>
      'Sanguinamento oltre i 7 giorni che interferisce con la vita quotidiana';

  @override
  String get kbRiskFlag4 => 'Stanchezza, capogiri, palpitazioni o fiato corto';

  @override
  String get kbTrackTag => 'Checklist';

  @override
  String get kbTrackTitle => 'Registra 6 aspetti utili';

  @override
  String get kbTrackLead => 'Bastano poche registrazioni, ma costanti.';

  @override
  String get kbTrackBody =>
      'Questi aspetti permettono di analizzare le tendenze e generare avvisi di rischio.';

  @override
  String get kbTrackBullet1 => 'Data di inizio, data di fine e durata';

  @override
  String get kbTrackBullet2 =>
      'Volume giornaliero o frequenza di cambio del prodotto';

  @override
  String get kbTrackBullet3 => 'Colore e coaguli';

  @override
  String get kbTrackBullet4 => 'Intensità del dolore e uso di farmaci';

  @override
  String get kbTrackBullet5 => 'Sanguinamento al di fuori delle mestruazioni';

  @override
  String get kbTrackBullet6 => 'Cambiamenti di energia e sonno';

  @override
  String get homeSubtitleActive =>
      'Registra giorno per giorno. Le bozze vengono salvate automaticamente.';

  @override
  String get firstDayGuide =>
      'Ti abbiamo portata alla data di inizio più recente. Registra prima questo giorno.';

  @override
  String get earliestDateReached => 'Hai raggiunto la data più vecchia';

  @override
  String get todayReached => 'Sei già su oggi';

  @override
  String deletedEvent(Object target) {
    return 'Eliminato: $target';
  }

  @override
  String get undo => 'Annulla';

  @override
  String get editEvent => 'Modifica evento';

  @override
  String get padType => 'Tipo di assorbente';

  @override
  String get tamponModel => 'Modello di assorbente interno';

  @override
  String get clotType => 'Tipo di coagulo';

  @override
  String get smallClot => 'Coagulo piccolo';

  @override
  String get largeClot => 'Coagulo grande';

  @override
  String get delete => 'Elimina';

  @override
  String get saveChanges => 'Salva modifiche';

  @override
  String get recordSaved => 'Registrazione salvata';

  @override
  String get recordSaveFailedDraftKept =>
      'Impossibile inviare. Le modifiche restano nella bozza locale.';

  @override
  String get recentDays => 'Ultimi 14 giorni';

  @override
  String get dateStripHint =>
      'Tocca una data per cambiarla. I punti indicano il colore, i numeri il volume.';

  @override
  String get previousDay => 'Giorno precedente';

  @override
  String get nextDay => 'Giorno successivo';

  @override
  String get today => 'Oggi';

  @override
  String get switching => 'Cambio in corso';

  @override
  String get todayLimit => 'Sei arrivata a oggi';

  @override
  String get markColorAndClots => 'Indica colore e coaguli';

  @override
  String get colorAndSymptoms => 'Colore e sintomi';

  @override
  String get addSmallClot => '+ Coagulo piccolo';

  @override
  String get addLargeClot => '+ Coagulo grande';

  @override
  String get recordedItems => 'Elementi registrati';

  @override
  String get todayRecords => 'Registrazioni di oggi';

  @override
  String get noRecordsToday => 'Ancora nessuna registrazione oggi.';

  @override
  String get saveRecord => 'Salva registrazione';

  @override
  String get synced => 'Sincronizzato';

  @override
  String symptomEvent(Object name) {
    return 'Sintomo · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'Assorbente · $type · $volume mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'Interno · $model · $volume mL';
  }

  @override
  String quotedEvent(Object name) {
    return '«$name»';
  }

  @override
  String get symptom => 'Sintomo';

  @override
  String get padRecord => 'Registrazione assorbente';

  @override
  String get tamponRecord => 'Registrazione assorbente interno';

  @override
  String get colorPink => 'Rosa';

  @override
  String get colorRed => 'Rosso';

  @override
  String get colorRust => 'Ruggine';

  @override
  String get colorDark => 'Rosso scuro';

  @override
  String get colorBrown => 'Marrone';

  @override
  String get draftPending => 'Bozza non inviata';

  @override
  String todayTotal(Object volume) {
    return 'Totale di oggi $volume mL';
  }

  @override
  String get realtimeVolumeHidden => 'Volume in tempo reale nascosto';

  @override
  String get clotEstimate => 'Stima dei coaguli';

  @override
  String get syncing => 'Sincronizzazione';

  @override
  String draftSavedAt(Object time) {
    return 'Bozza salvata $time';
  }

  @override
  String syncedAt(Object time) {
    return 'Sincronizzato $time';
  }

  @override
  String get cloudRecord => 'Registrazione nel cloud';

  @override
  String get quickInput => 'Aggiunta rapida';

  @override
  String get additionalInput => 'Aggiungi altro';

  @override
  String get precisionInputHint =>
      'Trascina per scegliere un valore preciso in mL.';

  @override
  String get quickInputHint =>
      'Tocca un valore predefinito per aggiungerlo rapidamente.';

  @override
  String addVolume(Object volume) {
    return 'Aggiungi $volume mL';
  }

  @override
  String get tapToAdd => 'Tocca per aggiungere';

  @override
  String get reviewBeforeSubmit => 'Controlla prima di inviare';

  @override
  String get submitAndStart => 'Invia e inizia a registrare';

  @override
  String completedProgress(Object current, Object total) {
    return 'Completate $current/$total';
  }

  @override
  String get previousQuestion => 'Precedente';

  @override
  String get skip => 'Salta';

  @override
  String get nextQuestion => 'Successiva';

  @override
  String get submittingShort => 'Invio';

  @override
  String get searchAndSelect => 'Cerca e seleziona';

  @override
  String get uncertain => 'Non so';

  @override
  String get uncertainOrForgot => 'Non so / non ricordo';

  @override
  String get preferNotToSay => 'Preferisco non rispondere';

  @override
  String get selectDate => 'Seleziona data';

  @override
  String get exactDate => 'Data esatta';

  @override
  String get yearMonthOnly => 'Solo anno e mese';

  @override
  String get year => 'Anno';

  @override
  String get month => 'Mese';

  @override
  String get analysisSubtitleActive =>
      'Esamina i rischi e i cambiamenti del ciclo.';

  @override
  String loadFailedWithError(Object error) {
    return 'Impossibile caricare: $error';
  }

  @override
  String get priorityRisks => 'Rischi prioritari';

  @override
  String get allCycles => 'Tutti i cicli';

  @override
  String get cycles => 'Cicli';

  @override
  String get noCycles => 'Non ci sono ancora cicli da analizzare.';

  @override
  String get moreCycles => 'Altri cicli';

  @override
  String get riskLinkCopied => 'Link di riferimento copiato';

  @override
  String get sharing => 'Condivisione...';

  @override
  String get share => 'Condividi';

  @override
  String get scoreUnit => 'pt';

  @override
  String get regularity => 'Regolarità';

  @override
  String get recentCycle => 'Ciclo recente';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · $days giorni · $volume mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · intervallo di $days giorni';
  }

  @override
  String get sourceAcogVital => 'ACOG: il ciclo mestruale come segno vitale';

  @override
  String get sourceMayoCycle =>
      'Mayo Clinic: nozioni di base sul ciclo mestruale';

  @override
  String get sourceCdcHeavy => 'CDC: sanguinamento mestruale abbondante';

  @override
  String get sourceNhsHeavy => 'NHS: mestruazioni abbondanti';

  @override
  String get sourceMayoHeavy =>
      'Mayo Clinic: sanguinamento mestruale abbondante';

  @override
  String get sourceWhoEndometriosis => 'OMS: endometriosi';

  @override
  String get ritualRecordSavedTitle => 'Registrato';

  @override
  String get ritualRecordSavedBody =>
      'I dati del tuo corpo di oggi sono stati salvati in modo sicuro.';

  @override
  String get ritualFirstRecordTitle => 'La tua prima registrazione';

  @override
  String get ritualFirstRecordBody =>
      'Qui iniziano i dati del tuo corpo. Continua a registrare e gli schemi emergeranno.';

  @override
  String get ritualOnboardingTitle => 'Il tuo profilo corporeo è pronto';

  @override
  String get ritualOnboardingBody =>
      'Da qui in poi, ogni registrazione ti aiuta a conoscerti un po\' meglio.';

  @override
  String get suggestEntry => 'Suggerisci un\'idea';

  @override
  String get suggestBody =>
      'Qualcosa non ti convince, o vorresti una funzione in più? Il team legge ogni messaggio.';

  @override
  String get suggestHint =>
      'Descrivi la tua idea o il problema che hai incontrato…';

  @override
  String get suggestSend => 'Invia';

  @override
  String get suggestThanks =>
      'Il tuo suggerimento è arrivato al team. Li leggiamo tutti.';

  @override
  String get suggestFailed => 'Invio non riuscito. Riprova.';
}
