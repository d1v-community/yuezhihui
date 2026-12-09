// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline =>
      'Σύνδεση με κωδικό email, αρχικό ερωτηματολόγιο και καθημερινή καταγραφή.';

  @override
  String get connecting => 'Σύνδεση...';

  @override
  String get continueAction => 'Συνέχεια';

  @override
  String get login => 'Σύνδεση';

  @override
  String get logout => 'Αποσύνδεση';

  @override
  String get email => 'Email';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'Αποστολή κωδικού';

  @override
  String get verificationCode => 'Κωδικός επαλήθευσης';

  @override
  String get verifyAndLogin => 'Επαλήθευση και σύνδεση';

  @override
  String get resendCode => 'Επανάληψη αποστολής';

  @override
  String get verifyEmail => 'Επαλήθευση email';

  @override
  String get enterEmail => 'Εισαγάγετε email';

  @override
  String get editEmail => 'Αλλαγή';

  @override
  String get clearEmail => 'Διαγραφή email';

  @override
  String get enterCode => 'Εισαγάγετε τον κωδικό επαλήθευσης';

  @override
  String get codePlaceholder => 'Εισαγάγετε τον 6ψήφιο κωδικό';

  @override
  String get pasteCode => 'Επικόλληση κωδικού';

  @override
  String get resendAvailable => 'Μπορείτε να στείλετε ξανά τον κωδικό';

  @override
  String resendCountdown(int seconds) {
    return 'Νέα αποστολή σε $seconds δ.';
  }

  @override
  String get devCode => 'Κωδικός επαλήθευσης (λειτουργία ανάπτυξης)';

  @override
  String get codeCopied => 'Ο κωδικός αντιγράφηκε';

  @override
  String get copyCode => 'Αντιγραφή κωδικού';

  @override
  String get fillAndLogin => 'Συμπλήρωση και σύνδεση';

  @override
  String get browseEncyclopedia => 'Περιήγηση στην εγκυκλοπαίδεια';

  @override
  String get codeResent => 'Στάλθηκε νέος κωδικός επαλήθευσης';

  @override
  String get clipboardCodeMissing => 'Το πρόχειρο δεν περιέχει 6ψήφιο κωδικό';

  @override
  String get emailCodeLogin => 'Σύνδεση με κωδικό email';

  @override
  String get codeSentDescription =>
      'Ένας 6ψήφιος κωδικός επαλήθευσης στάλθηκε στο email σας.';

  @override
  String get verificationStep => 'Επαλήθευση';

  @override
  String get sendCodeFailed =>
      'Δεν ήταν δυνατή η αποστολή του κωδικού. Δοκιμάστε ξανά.';

  @override
  String get invalidOrExpiredCode =>
      'Ο κωδικός δεν είναι έγκυρος ή έχει λήξει.';

  @override
  String get loginFailed => 'Δεν ήταν δυνατή η σύνδεση. Δοκιμάστε ξανά.';

  @override
  String get unexpectedError => 'Κάτι πήγε στραβά. Δοκιμάστε ξανά.';

  @override
  String get codeSentHint => 'Στάλθηκε κωδικός σε αυτό το email.';

  @override
  String get marketingHint => 'Δεν στέλνουμε διαφημιστικά email.';

  @override
  String get invalidEmail => 'Εισαγάγετε έγκυρη διεύθυνση email.';

  @override
  String get invalidCode => 'Εισαγάγετε τον 6ψήφιο κωδικό.';

  @override
  String get loadFailed => 'Δεν ήταν δυνατή η φόρτωση. Δοκιμάστε ξανά.';

  @override
  String get homeTab => 'Ημέρα';

  @override
  String get analysisTab => 'Ανάλυση';

  @override
  String get encyclopediaTab => 'Εγκυκλοπαίδεια';

  @override
  String get settingsTab => 'Ρυθμίσεις';

  @override
  String get homeTitle => 'Καθημερινή καταγραφή';

  @override
  String get homeSubtitle =>
      'Διατηρεί τις ελαφριές κάρτες και το απαλό φόντο της εφαρμογής Taro.';

  @override
  String get openOnboarding => 'Συνέχεια ερωτηματολογίου';

  @override
  String get viewAnalysis => 'Προβολή ανάλυσης';

  @override
  String get todaySummary => 'Σήμερα';

  @override
  String get signedInAs => 'Συνδεδεμένη ως';

  @override
  String get analysisTitle => 'Ανάλυση';

  @override
  String get analysisSubtitle =>
      'Οι καταγραφές ομαδοποιούνται σε κύκλους με ενδείξεις τάσεων και κινδύνων.';

  @override
  String get startAnalysis => 'Έναρξη ανάλυσης';

  @override
  String get healthScore => 'Βαθμολογία υγείας';

  @override
  String get cycleCount => 'Αριθμός κύκλων';

  @override
  String get trend => 'Τάση';

  @override
  String get settingsTitle => 'Ρυθμίσεις';

  @override
  String get settingsSubtitle =>
      'Λογαριασμός, απόρρητο και προτιμήσεις καταγραφής.';

  @override
  String get signedInAccount => 'Συνδεδεμένος λογαριασμός';

  @override
  String get accountSection => 'Λογαριασμός';

  @override
  String get privacyLanguageSection => 'Απόρρητο και γλώσσα';

  @override
  String get recordDisplaySection => 'Εμφάνιση καταγραφών';

  @override
  String get supportFeedbackSection => 'Υποστήριξη και σχόλια';

  @override
  String get nickname => 'Ψευδώνυμο';

  @override
  String get nicknameSaved => 'Το ψευδώνυμο αποθηκεύτηκε';

  @override
  String get saving => 'Αποθήκευση...';

  @override
  String get saveNickname => 'Αποθήκευση ψευδωνύμου';

  @override
  String get tamponHabit => 'Χρησιμοποιώ ταμπόν';

  @override
  String get tamponHabitHint =>
      'Συγχρονίζεται με τον λογαριασμό σας και ορίζει αν τα ταμπόν εμφανίζονται στην αρχική σελίδα';

  @override
  String get showTamponRecords => 'Εμφάνιση ταμπόν';

  @override
  String get hideTamponRecords => 'Απόκρυψη ταμπόν';

  @override
  String researchConsent(Object status) {
    return 'Συναίνεση για έρευνα: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'Κατάσταση συναίνεσης για έρευνα: $status';
  }

  @override
  String get consentAgreed => 'Συναινώ';

  @override
  String get consentDeclined => 'Δεν συναινώ';

  @override
  String get consentNotSet => 'Δεν έχει οριστεί';

  @override
  String get consentUnavailable => 'Μη διαθέσιμο';

  @override
  String get editResearchConsent => 'Αλλαγή συναίνεσης για έρευνα';

  @override
  String get savingPreferences => 'Αποθήκευση προτιμήσεων...';

  @override
  String get preferencesSaveFailed =>
      'Η αποθήκευση απέτυχε. Επαναφέρθηκαν οι προηγούμενες ρυθμίσεις.';

  @override
  String get displaySettingsSaved => 'Οι ρυθμίσεις εμφάνισης αποθηκεύτηκαν';

  @override
  String get inputModeSaved => 'Ο τρόπος εισαγωγής αποθηκεύτηκε';

  @override
  String get showPadModule => 'Εμφάνιση σερβιετών';

  @override
  String get showPadModuleHint =>
      'Επηρεάζει μόνο την αρχική σελίδα, όχι τις αποθηκευμένες καταγραφές';

  @override
  String get showRealtimeBleeding =>
      'Εμφάνιση ποσότητας αιμορραγίας σε πραγματικό χρόνο';

  @override
  String get showRealtimeBleedingHint =>
      'Κρύβει μόνο τη σύνοψη, χωρίς να επηρεάζει καταγραφές ή ανάλυση';

  @override
  String get inputMode => 'Τρόπος εισαγωγής';

  @override
  String get inputModeHint =>
      'Στη λειτουργία ακρίβειας ρυθμίζετε την ποσότητα με ρυθμιστικό. Στη γρήγορη λειτουργία προσθέτετε με κουμπιά.';

  @override
  String get padPrecisionMode => 'Λειτουργία ακρίβειας για σερβιέτες';

  @override
  String get tamponPrecisionMode => 'Λειτουργία ακρίβειας για ταμπόν';

  @override
  String get dragSliderInput => 'Σύρετε το ρυθμιστικό';

  @override
  String get quickButtonInput => 'Πατήστε ένα κουμπί για γρήγορη προσθήκη';

  @override
  String get padPrecisionPreview =>
      'Προεπισκόπηση λειτουργίας ακρίβειας για σερβιέτες';

  @override
  String get tamponPrecisionPreview =>
      'Προεπισκόπηση λειτουργίας ακρίβειας για ταμπόν';

  @override
  String get previewSpecifications => 'Δείτε μεγέθη και ποσότητες';

  @override
  String get previewTamponHeight => 'Δείτε τύπους και ύψος απορρόφησης';

  @override
  String get previewEnabledEffect => 'Δείτε πώς θα φαίνεται';

  @override
  String get padPreviewTitle =>
      'Σερβιέτα · Προεπισκόπηση λειτουργίας ακρίβειας';

  @override
  String get tamponPreviewTitle =>
      'Ταμπόν · Προεπισκόπηση λειτουργίας ακρίβειας';

  @override
  String get precisionEnabledCaption =>
      'Η εισαγωγή ακριβείας είναι ενεργή. Η αρχική σελίδα χρησιμοποιεί τα ίδια μεγέθη και το ίδιο ρυθμιστικό.';

  @override
  String get tamponPrecisionEnabledCaption =>
      'Η εισαγωγή ακριβείας είναι ενεργή. Το ύψος απορρόφησης αλλάζει ανάλογα με την ποσότητα.';

  @override
  String get quickModeCaption =>
      'Είναι ενεργή η γρήγορη λειτουργία. Ενεργοποιήστε τη λειτουργία ακρίβειας για εισαγωγή με ρυθμιστικό στην αρχική σελίδα.';

  @override
  String get padUnit => 'mL / σερβιέτα';

  @override
  String get tamponUnit => 'mL / ταμπόν';

  @override
  String get padLiner => 'Σερβιετάκι';

  @override
  String get padDay => 'Ημέρας';

  @override
  String get padNight => 'Νύχτας';

  @override
  String get padPants => 'Εσώρουχο περιόδου';

  @override
  String get tamponMini => 'Mini';

  @override
  String get tamponRegular => 'Normal';

  @override
  String get tamponLarge => 'Super';

  @override
  String get tamponSuper => 'Super Plus';

  @override
  String get pad => 'Σερβιέτα';

  @override
  String get tampon => 'Ταμπόν';

  @override
  String bleedingVolume(Object volume) {
    return 'Ποσότητα $volume';
  }

  @override
  String get volumeLow => 'Λίγη';

  @override
  String get volumeMedium => 'Μέτρια';

  @override
  String get volumeHigh => 'Πολλή';

  @override
  String get preview => 'Προεπισκόπηση';

  @override
  String get done => 'Τέλος';

  @override
  String get submitFeedback => 'Αποστολή σχολίων';

  @override
  String get deleteAccount => 'Διαγραφή λογαριασμού';

  @override
  String get deleteAccountDescription =>
      'Με τη διαγραφή του λογαριασμού αποσυνδέεστε αμέσως. Αν εγγραφείτε ξανά με το ίδιο email, θα δημιουργηθεί νέος λογαριασμός και τα τρέχοντα δεδομένα δεν θα επανέλθουν.';

  @override
  String get confirmCurrentEmail =>
      'Εισαγάγετε το τρέχον email σας για επιβεβαίωση της διαγραφής:';

  @override
  String get confirmEmail => 'Επιβεβαίωση email';

  @override
  String get deletingAccountState =>
      'Διαγραφή λογαριασμού και τερματισμός της τρέχουσας συνεδρίας...';

  @override
  String get cancel => 'Ακύρωση';

  @override
  String get deleting => 'Διαγραφή...';

  @override
  String get confirmDelete => 'Επιβεβαίωση διαγραφής';

  @override
  String get confirmDeleteEmailError =>
      'Εισαγάγετε το email με το οποίο έχετε συνδεθεί για επιβεβαίωση της διαγραφής';

  @override
  String get accountDeleted =>
      'Ο λογαριασμός διαγράφηκε. Με νέα εγγραφή δημιουργείται νέος λογαριασμός.';

  @override
  String get guestBanner =>
      'Λειτουργία επισκέπτη: η εγκυκλοπαίδεια είναι διαθέσιμη, αλλά η καταγραφή και η ανάλυση απαιτούν σύνδεση.';

  @override
  String get goToLogin => 'Σύνδεση';

  @override
  String get continueAfterLogin => 'Συνέχεια μετά τη σύνδεση';

  @override
  String get loginRequired =>
      'Συνδεθείτε για να χρησιμοποιήσετε αυτή τη λειτουργία.';

  @override
  String get loginBenefitDescription =>
      'Συνδεθείτε για να αποθηκεύετε τις καθημερινές καταγραφές, να βλέπετε την ανάλυση και να συγχρονίζετε τα δεδομένα σας σε όλες τις συσκευές.';

  @override
  String get loginBenefitRecords => 'Οι καταγραφές σας με ασφάλεια';

  @override
  String get loginBenefitAnalysis => 'Αυτόματη ανάλυση κύκλων';

  @override
  String get loginBenefitSync => 'Συγχρονισμός σε όλες τις συσκευές';

  @override
  String get browseFirst => 'Πρώτα μια ματιά';

  @override
  String get language => 'Γλώσσα';

  @override
  String get languageSystem => 'Όπως το σύστημα';

  @override
  String get languageZh => 'Κινεζικά';

  @override
  String get languageEn => 'English';

  @override
  String get apiBaseUrl => 'Διεύθυνση API';

  @override
  String get copyTokenHint =>
      'Η εφαρμογή Flutter χρησιμοποιεί Bearer token και δεν βασίζεται σε cookies.';

  @override
  String get loggedOut => 'Αποσυνδεθήκατε';

  @override
  String get onboardingTitle => 'Ερωτηματολόγιο';

  @override
  String get onboardingSubtitle =>
      'Το αποθετήριο διαθέτει ήδη πλήρες API ερωτηματολογίου. Στο Flutter υπάρχει προσωρινά μια σελίδα κράτησης θέσης, που θα ολοκληρωθεί με βάση τη ροή του Taro.';

  @override
  String get goToHome => 'Στην αρχική';

  @override
  String get unknown => 'Δεν έχει οριστεί';

  @override
  String get authenticated => 'Συνδεδεμένη';

  @override
  String get notAuthenticated => 'Αποσυνδεδεμένη';

  @override
  String get useTampon => 'Ενεργοποίηση ενότητας ταμπόν';

  @override
  String get refresh => 'Ανανέωση';

  @override
  String get loading => 'Φόρτωση...';

  @override
  String get retry => 'Επανάληψη';

  @override
  String get guestGateTitle => 'Απαιτείται σύνδεση';

  @override
  String get guestGateDescription =>
      'Η εγκυκλοπαίδεια είναι δημόσια. Η καταγραφή, η ανάλυση και οι ρυθμίσεις απαιτούν σύνδεση.';

  @override
  String get backToEncyclopedia => 'Πίσω στην εγκυκλοπαίδεια';

  @override
  String get feedbackTitle => 'Σχόλια';

  @override
  String get feedbackType => 'Τύπος θέματος';

  @override
  String get feedbackBug => 'Σφάλμα';

  @override
  String get feedbackExperience => 'Ευχρηστία';

  @override
  String get feedbackFeature => 'Πρόταση λειτουργίας';

  @override
  String get feedbackContent => 'Περιεχόμενο';

  @override
  String get feedbackOther => 'Άλλο';

  @override
  String get feedbackSubmitted => 'Στάλθηκε';

  @override
  String get feedbackDraftRestored => 'Το πρόχειρο επανήλθε';

  @override
  String get feedbackDraftHint => 'Το πρόχειρο αποθηκεύεται αυτόματα';

  @override
  String feedbackDraftSaved(Object time) {
    return 'Το πρόχειρο αποθηκεύτηκε $time';
  }

  @override
  String get feedbackDescription => 'Περιγραφή';

  @override
  String get feedbackDescriptionHint =>
      'Περιγράψτε τι κάνατε, τι περιμένατε και τι είδατε';

  @override
  String get feedbackSpecificHint =>
      'Οι λεπτομέρειες μάς βοηθούν να το διερευνήσουμε';

  @override
  String get feedbackMinimumHint => 'Τουλάχιστον 5 χαρακτήρες';

  @override
  String get feedbackContact => 'Επικοινωνία (προαιρετικά)';

  @override
  String get feedbackContactHint => 'Email / εφαρμογή μηνυμάτων / τηλέφωνο';

  @override
  String get submitting => 'Αποστολή...';

  @override
  String get cycleDetail => 'Λεπτομέρειες κύκλου';

  @override
  String get cycleShareCopied => 'Ο σύνδεσμος του κύκλου αντιγράφηκε';

  @override
  String get cycleSummaryCopied => 'Η σύνοψη του κύκλου αντιγράφηκε';

  @override
  String get copyCycleSummary => 'Αντιγραφή σύνοψης κύκλου';

  @override
  String get explanationLinkCopied => 'Ο σύνδεσμος επεξήγησης αντιγράφηκε';

  @override
  String get dailyDetails => 'Ανά ημέρα';

  @override
  String get noBleedingDays =>
      'Δεν έχουν καταγραφεί ημέρες αιμορραγίας σε αυτόν τον κύκλο.';

  @override
  String get productSettlement => 'Σύνοψη προϊόντων';

  @override
  String get cycleLoadFailed =>
      'Δεν ήταν δυνατή η φόρτωση των λεπτομερειών του κύκλου';

  @override
  String daysAndVolume(Object days, Object volume) {
    return 'Ημέρες: $days · $volume mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'Χρώμα: $color · θρόμβοι: $clot · συμπτώματα: $symptoms';
  }

  @override
  String get notRecorded => 'Δεν καταγράφηκε';

  @override
  String get level => 'Επίπεδο';

  @override
  String get distribution => 'Κατανομή';

  @override
  String get color => 'Χρώμα';

  @override
  String get clot => 'Θρόμβοι';

  @override
  String get distributionAbnormal => 'Απόκλιση στην κατανομή';

  @override
  String get colorAbnormal => 'Απόκλιση στο χρώμα';

  @override
  String get clotAbnormal => 'Απόκλιση στους θρόμβους';

  @override
  String get trendStable => 'Η συνολική τάση είναι σταθερή';

  @override
  String summaryHighlights(Object highlights) {
    return 'Κύρια σημεία: $highlights';
  }

  @override
  String get encyclopediaTitle => 'Εγκυκλοπαίδεια';

  @override
  String get encyclopediaSubtitle =>
      'Κατανοήστε την ποσότητα, τους κινδύνους και τις αλλαγές.';

  @override
  String get encyclopediaNote => 'ΣΗΜΕΙΩΣΗ ΥΓΕΙΑΣ';

  @override
  String get encyclopediaHeroTitle => 'Η ποσότητα της περιόδου, με σαφήνεια';

  @override
  String get encyclopediaHeroBody =>
      'Η ποσότητα της ροής μπορεί να γίνει κατανοητή και να εκτιμηθεί. Είναι ένα πραγματικό σήμα υγείας.';

  @override
  String get copiedLink => 'Ο σύνδεσμος αντιγράφηκε';

  @override
  String get collapse => 'Σύμπτυξη';

  @override
  String get expand => 'Ανάπτυξη';

  @override
  String get keyPoints => 'Βασικά σημεία';

  @override
  String get redFlags => 'Προειδοποιητικά σημάδια';

  @override
  String get kbVitalTag => 'Παρακολούθηση';

  @override
  String get kbVitalTitle => 'Η έμμηνος ρύση είναι ζωτικό σημείο';

  @override
  String get kbVitalLead =>
      'Η διάρκεια του κύκλου, η ποσότητα, το χρώμα, ο πόνος και το μοτίβο της αιμορραγίας στέλνουν όλα σήματα.';

  @override
  String get kbVitalBody1 =>
      'Δείτε κάθε περίοδο ως ένα μηνιαίο στιγμιότυπο υγείας, για να εντοπίζετε νωρίτερα έντονη αιμορραγία, κίνδυνο αναιμίας ή επίμονο πόνο.';

  @override
  String get kbVitalBody2 =>
      'Η συνεπής καταγραφή μετατρέπει τα ασαφή συμπτώματα σε συγκρίσιμα δεδομένα που μπορείτε να συζητήσετε με γιατρό.';

  @override
  String get kbVitalBullet1 =>
      'Καταγράψτε τις αλλαγές για να τις βλέπετε καθαρά, χωρίς άγχος';

  @override
  String get kbVitalBullet2 =>
      'Τα μοτίβα μετρούν περισσότερο από μια ασυνήθιστη ημέρα';

  @override
  String get kbVitalBullet3 =>
      'Οι σαφείς περιγραφές βοηθούν σε καλύτερες αποφάσεις';

  @override
  String get kbNormalTag => 'Βασικά';

  @override
  String get kbNormalTitle =>
      'Γνωρίστε το φυσιολογικό εύρος για να εντοπίζετε αλλαγές';

  @override
  String get kbNormalLead => 'Η περίοδος δεν αφορά μόνο το αν ήρθε.';

  @override
  String get kbNormalBody =>
      'Εξετάστε μαζί τη χρονική στιγμή, τη διάρκεια, την ποσότητα, τους θρόμβους, το χρώμα και τον πόνο. Οι απότομες αλλαγές χρειάζονται προσοχή.';

  @override
  String get kbNormalBullet1 =>
      'Κύκλοι 21–35 ημερών είναι συνηθισμένοι· σημασία έχει το δικό σας μοτίβο';

  @override
  String get kbNormalBullet2 =>
      'Η περίοδος διαρκεί συνήθως 3–7 ημέρες· αιμορραγία πάνω από 8 ημέρες είναι παρατεταμένη και χρειάζεται προσοχή';

  @override
  String get kbNormalBullet3 =>
      '20–80 mL ανά κύκλο είναι συνηθισμένα· πολύ περισσότερα ίσως υποδηλώνουν κίνδυνο';

  @override
  String get kbNormalBullet4 =>
      'Συχνοί μεγάλοι θρόμβοι, κόπωση, ζάλη ή νυχτερινές διαρροές αξίζει να καταγράφονται';

  @override
  String get kbRiskTag => 'Κίνδυνος';

  @override
  String get kbRiskTitle => 'Η έντονη αιμορραγία συχνά παραβλέπεται';

  @override
  String get kbRiskLead =>
      'Η έντονη ροή δεν είναι σημάδι καλύτερης υγείας και δεν πρέπει να αγνοείται.';

  @override
  String get kbRiskBody =>
      'Δώστε προσοχή αν χρειάζεται συχνή αλλαγή προϊόντων, αν επηρεάζεται ο ύπνος ή η εργασία, ή αν εμφανίζονται κόπωση και ζάλη.';

  @override
  String get kbRiskFlag1 =>
      'Μια σερβιέτα ή ένα ταμπόν μουσκεύει κάθε ώρα για αρκετές ώρες';

  @override
  String get kbRiskFlag2 =>
      'Αλλαγή προϊόντων μέσα στη νύχτα ή χρήση πολλών προϊόντων μαζί';

  @override
  String get kbRiskFlag3 =>
      'Αιμορραγία πάνω από 7 ημέρες που διαταράσσει την καθημερινότητα';

  @override
  String get kbRiskFlag4 => 'Κόπωση, ζάλη, αίσθημα παλμών ή δύσπνοια';

  @override
  String get kbTrackTag => 'Λίστα ελέγχου';

  @override
  String get kbTrackTitle => 'Καταγράψτε 6 χρήσιμες παραμέτρους';

  @override
  String get kbTrackLead => 'Αρκεί ένα μικρό αλλά σταθερό σύνολο καταγραφών.';

  @override
  String get kbTrackBody =>
      'Αυτές οι παράμετροι υποστηρίζουν την ανάλυση τάσεων και τις ειδοποιήσεις κινδύνου.';

  @override
  String get kbTrackBullet1 => 'Ημερομηνία έναρξης, λήξης και διάρκεια';

  @override
  String get kbTrackBullet2 =>
      'Ημερήσια ποσότητα ή συχνότητα αλλαγής προϊόντων';

  @override
  String get kbTrackBullet3 => 'Χρώμα και θρόμβοι';

  @override
  String get kbTrackBullet4 => 'Ένταση πόνου και λήψη φαρμάκων';

  @override
  String get kbTrackBullet5 => 'Αιμορραγία εκτός περιόδου';

  @override
  String get kbTrackBullet6 => 'Αλλαγές στην ενέργεια και τον ύπνο';

  @override
  String get homeSubtitleActive =>
      'Καταγραφή ανά ημέρα. Τα πρόχειρα αποθηκεύονται αυτόματα.';

  @override
  String get firstDayGuide =>
      'Μεταφερθήκατε στην πιο πρόσφατη ημερομηνία έναρξης. Καταγράψτε πρώτα αυτή την ημέρα.';

  @override
  String get earliestDateReached => 'Φτάσατε στην πιο πρώιμη ημερομηνία';

  @override
  String get todayReached => 'Είστε ήδη στη σημερινή ημέρα';

  @override
  String deletedEvent(Object target) {
    return 'Διαγράφηκε: $target';
  }

  @override
  String get undo => 'Αναίρεση';

  @override
  String get editEvent => 'Επεξεργασία καταγραφής';

  @override
  String get padType => 'Τύπος σερβιέτας';

  @override
  String get tamponModel => 'Τύπος ταμπόν';

  @override
  String get clotType => 'Τύπος θρόμβου';

  @override
  String get smallClot => 'Μικρός θρόμβος';

  @override
  String get largeClot => 'Μεγάλος θρόμβος';

  @override
  String get delete => 'Διαγραφή';

  @override
  String get saveChanges => 'Αποθήκευση αλλαγών';

  @override
  String get recordSaved => 'Η καταγραφή αποθηκεύτηκε';

  @override
  String get recordSaveFailedDraftKept =>
      'Η υποβολή απέτυχε. Οι αλλαγές παραμένουν στο τοπικό πρόχειρο.';

  @override
  String get recentDays => 'Τελευταίες 14 ημέρες';

  @override
  String get dateStripHint =>
      'Πατήστε μια ημερομηνία για εναλλαγή. Οι κουκκίδες δείχνουν το χρώμα, οι αριθμοί την ποσότητα.';

  @override
  String get previousDay => 'Προηγούμενη ημέρα';

  @override
  String get nextDay => 'Επόμενη ημέρα';

  @override
  String get today => 'Σήμερα';

  @override
  String get switching => 'Εναλλαγή';

  @override
  String get todayLimit => 'Είναι σήμερα';

  @override
  String get markColorAndClots => 'Σημειώστε χρώμα και θρόμβους';

  @override
  String get colorAndSymptoms => 'Χρώμα και συμπτώματα';

  @override
  String get addSmallClot => '+ Μικρός θρόμβος';

  @override
  String get addLargeClot => '+ Μεγάλος θρόμβος';

  @override
  String get recordedItems => 'Καταγεγραμμένα';

  @override
  String get todayRecords => 'Σημερινές καταγραφές';

  @override
  String get noRecordsToday => 'Δεν υπάρχουν ακόμα καταγραφές σήμερα.';

  @override
  String get saveRecord => 'Αποθήκευση καταγραφής';

  @override
  String get synced => 'Συγχρονίστηκε';

  @override
  String symptomEvent(Object name) {
    return 'Σύμπτωμα · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'Σερβιέτα · $type · $volume mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'Ταμπόν · $model · $volume mL';
  }

  @override
  String quotedEvent(Object name) {
    return '«$name»';
  }

  @override
  String get symptom => 'Σύμπτωμα';

  @override
  String get padRecord => 'Καταγραφή σερβιέτας';

  @override
  String get tamponRecord => 'Καταγραφή ταμπόν';

  @override
  String get colorPink => 'Ροζ';

  @override
  String get colorRed => 'Κόκκινο';

  @override
  String get colorRust => 'Σκουριά';

  @override
  String get colorDark => 'Σκούρο κόκκινο';

  @override
  String get colorBrown => 'Καφέ';

  @override
  String get draftPending => 'Μη υποβληθέν πρόχειρο';

  @override
  String todayTotal(Object volume) {
    return 'Σύνολο σήμερα: $volume mL';
  }

  @override
  String get realtimeVolumeHidden => 'Η ποσότητα είναι κρυφή';

  @override
  String get clotEstimate => 'Εκτίμηση θρόμβων';

  @override
  String get syncing => 'Συγχρονισμός';

  @override
  String draftSavedAt(Object time) {
    return 'Το πρόχειρο αποθηκεύτηκε $time';
  }

  @override
  String syncedAt(Object time) {
    return 'Συγχρονίστηκε $time';
  }

  @override
  String get cloudRecord => 'Καταγραφή στο cloud';

  @override
  String get quickInput => 'Γρήγορη προσθήκη';

  @override
  String get additionalInput => 'Προσθήκη κι άλλων';

  @override
  String get precisionInputHint => 'Σύρετε για να επιλέξετε ακριβή τιμή σε mL.';

  @override
  String get quickInputHint =>
      'Πατήστε μια προκαθορισμένη τιμή για γρήγορη προσθήκη.';

  @override
  String addVolume(Object volume) {
    return 'Προσθήκη $volume mL';
  }

  @override
  String get tapToAdd => 'Πατήστε για προσθήκη';

  @override
  String get reviewBeforeSubmit => 'Ελέγξτε πριν την υποβολή';

  @override
  String get submitAndStart => 'Υποβολή και έναρξη καταγραφής';

  @override
  String completedProgress(Object current, Object total) {
    return 'Ολοκληρώθηκαν $current/$total';
  }

  @override
  String get previousQuestion => 'Προηγούμενη';

  @override
  String get skip => 'Παράλειψη';

  @override
  String get nextQuestion => 'Επόμενη';

  @override
  String get submittingShort => 'Υποβολή';

  @override
  String get searchAndSelect => 'Αναζήτηση και επιλογή';

  @override
  String get uncertain => 'Δεν είμαι σίγουρη';

  @override
  String get uncertainOrForgot => 'Δεν είμαι σίγουρη / δεν θυμάμαι';

  @override
  String get preferNotToSay => 'Προτιμώ να μην απαντήσω';

  @override
  String get selectDate => 'Επιλογή ημερομηνίας';

  @override
  String get exactDate => 'Ακριβής ημερομηνία';

  @override
  String get yearMonthOnly => 'Μόνο έτος και μήνας';

  @override
  String get year => 'Έτος';

  @override
  String get month => 'Μήνας';

  @override
  String get analysisSubtitleActive =>
      'Δείτε κινδύνους και αλλαγές του κύκλου.';

  @override
  String loadFailedWithError(Object error) {
    return 'Δεν ήταν δυνατή η φόρτωση: $error';
  }

  @override
  String get priorityRisks => 'Κύριοι κίνδυνοι';

  @override
  String get allCycles => 'Όλοι οι κύκλοι';

  @override
  String get cycles => 'Κύκλοι';

  @override
  String get noCycles => 'Δεν υπάρχουν ακόμα κύκλοι για ανάλυση.';

  @override
  String get moreCycles => 'Περισσότεροι κύκλοι';

  @override
  String get riskLinkCopied => 'Ο σύνδεσμος πηγής αντιγράφηκε';

  @override
  String get sharing => 'Κοινοποίηση...';

  @override
  String get share => 'Κοινοποίηση';

  @override
  String get scoreUnit => 'μον.';

  @override
  String get regularity => 'Κανονικότητα';

  @override
  String get recentCycle => 'Πρόσφατος κύκλος';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · ημέρες: $days · $volume mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · διάστημα, ημέρες: $days';
  }

  @override
  String get sourceAcogVital => 'ACOG: Ο εμμηνορροϊκός κύκλος ως ζωτικό σημείο';

  @override
  String get sourceMayoCycle =>
      'Mayo Clinic: Βασικά στοιχεία του εμμηνορροϊκού κύκλου';

  @override
  String get sourceCdcHeavy => 'CDC: Έντονη εμμηνορροϊκή αιμορραγία';

  @override
  String get sourceNhsHeavy => 'NHS: Έντονες περίοδοι';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic: Έντονη εμμηνορροϊκή αιμορραγία';

  @override
  String get sourceWhoEndometriosis => 'ΠΟΥ: Ενδομητρίωση';

  @override
  String get ritualRecordSavedTitle => 'Καταγράφηκε';

  @override
  String get ritualRecordSavedBody =>
      'Τα σημερινά δεδομένα του σώματός σας αποθηκεύτηκαν με ασφάλεια.';

  @override
  String get ritualFirstRecordTitle => 'Η πρώτη σας καταγραφή';

  @override
  String get ritualFirstRecordBody =>
      'Εδώ ξεκινούν τα δεδομένα του σώματός σας. Συνεχίστε και τα μοτίβα θα αναδυθούν.';

  @override
  String get ritualOnboardingTitle => 'Το προφίλ σας είναι έτοιμο';

  @override
  String get ritualOnboardingBody =>
      'Από εδώ και πέρα, κάθε καταγραφή σάς βοηθά να καταλαβαίνετε λίγο καλύτερα τον εαυτό σας.';

  @override
  String get suggestEntry => 'Προτείνετε μια ιδέα';

  @override
  String get suggestBody =>
      'Κάτι δεν σας φαίνεται σωστό ή θα θέλατε μια λειτουργία; Η ομάδα διαβάζει κάθε μήνυμα.';

  @override
  String get suggestHint =>
      'Περιγράψτε την ιδέα σας ή το πρόβλημα που συναντήσατε…';

  @override
  String get suggestSend => 'Αποστολή';

  @override
  String get suggestThanks =>
      'Η πρότασή σας έφτασε στην ομάδα. Διαβάζουμε κάθε μία.';

  @override
  String get suggestFailed => 'Η αποστολή απέτυχε. Δοκιμάστε ξανά.';
}
