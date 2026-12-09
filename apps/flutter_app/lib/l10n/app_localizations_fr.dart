// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline =>
      'Connexion par e-mail, questionnaire d\'accueil et suivi quotidien.';

  @override
  String get connecting => 'Connexion en cours...';

  @override
  String get continueAction => 'Continuer';

  @override
  String get login => 'Se connecter';

  @override
  String get logout => 'Se déconnecter';

  @override
  String get email => 'E-mail';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'Envoyer le code';

  @override
  String get verificationCode => 'Code de vérification';

  @override
  String get verifyAndLogin => 'Vérifier et se connecter';

  @override
  String get resendCode => 'Renvoyer';

  @override
  String get verifyEmail => 'Vérifier l\'e-mail';

  @override
  String get enterEmail => 'Saisissez votre e-mail';

  @override
  String get editEmail => 'Modifier';

  @override
  String get clearEmail => 'Effacer l\'e-mail';

  @override
  String get enterCode => 'Saisissez le code de vérification';

  @override
  String get codePlaceholder => 'Saisissez le code à 6 chiffres';

  @override
  String get pasteCode => 'Coller le code';

  @override
  String get resendAvailable => 'Vous pouvez renvoyer le code';

  @override
  String resendCountdown(int seconds) {
    return 'Renvoyer dans $seconds s';
  }

  @override
  String get devCode => 'Code de vérification de développement';

  @override
  String get codeCopied => 'Code de vérification copié';

  @override
  String get copyCode => 'Copier le code';

  @override
  String get fillAndLogin => 'Remplir et se connecter';

  @override
  String get browseEncyclopedia => 'Parcourir l\'encyclopédie';

  @override
  String get codeResent => 'Un nouveau code de vérification a été envoyé';

  @override
  String get clipboardCodeMissing =>
      'Le presse-papiers ne contient pas de code à 6 chiffres';

  @override
  String get emailCodeLogin => 'Se connecter avec un code par e-mail';

  @override
  String get codeSentDescription =>
      'Un code de vérification à 6 chiffres a été envoyé à votre adresse e-mail.';

  @override
  String get verificationStep => 'Vérifier';

  @override
  String get sendCodeFailed =>
      'Impossible d\'envoyer le code de vérification. Veuillez réessayer.';

  @override
  String get invalidOrExpiredCode =>
      'Le code de vérification est invalide ou a expiré.';

  @override
  String get loginFailed => 'Connexion impossible. Veuillez réessayer.';

  @override
  String get unexpectedError =>
      'Une erreur s\'est produite. Veuillez réessayer.';

  @override
  String get codeSentHint => 'Un code a été envoyé à cette adresse e-mail.';

  @override
  String get marketingHint => 'Nous n\'envoyons pas d\'e-mails publicitaires.';

  @override
  String get invalidEmail => 'Saisissez une adresse e-mail valide.';

  @override
  String get invalidCode => 'Saisissez le code à 6 chiffres.';

  @override
  String get loadFailed => 'Chargement impossible. Veuillez réessayer.';

  @override
  String get homeTab => 'Quotidien';

  @override
  String get analysisTab => 'Analyse';

  @override
  String get encyclopediaTab => 'Encyclopédie';

  @override
  String get settingsTab => 'Réglages';

  @override
  String get homeTitle => 'Suivi quotidien';

  @override
  String get homeSubtitle =>
      'Conserve la mise en page en cartes légères et le fond doux de l\'app Taro.';

  @override
  String get openOnboarding => 'Reprendre le questionnaire';

  @override
  String get viewAnalysis => 'Voir l\'analyse';

  @override
  String get todaySummary => 'Aujourd\'hui';

  @override
  String get signedInAs => 'Connectée en tant que';

  @override
  String get analysisTitle => 'Analyse';

  @override
  String get analysisSubtitle =>
      'Les enregistrements sont regroupés en cycles, avec tendances et alertes de risque.';

  @override
  String get startAnalysis => 'Lancer l\'analyse';

  @override
  String get healthScore => 'Score de santé';

  @override
  String get cycleCount => 'Nombre de cycles';

  @override
  String get trend => 'Tendance';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get settingsSubtitle =>
      'Compte, confidentialité et préférences de suivi.';

  @override
  String get signedInAccount => 'Compte connecté';

  @override
  String get accountSection => 'Compte';

  @override
  String get privacyLanguageSection => 'Confidentialité et langue';

  @override
  String get recordDisplaySection => 'Affichage du suivi';

  @override
  String get supportFeedbackSection => 'Aide et commentaires';

  @override
  String get nickname => 'Pseudo';

  @override
  String get nicknameSaved => 'Pseudo enregistré';

  @override
  String get saving => 'Enregistrement...';

  @override
  String get saveNickname => 'Enregistrer le pseudo';

  @override
  String get tamponHabit => 'J\'utilise des tampons';

  @override
  String get tamponHabitHint =>
      'Synchronisé avec votre compte ; détermine si le suivi des tampons apparaît sur la page d\'accueil';

  @override
  String get showTamponRecords => 'Afficher le suivi des tampons';

  @override
  String get hideTamponRecords => 'Masquer le suivi des tampons';

  @override
  String researchConsent(Object status) {
    return 'Consentement à la recherche : $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'Statut du consentement à la recherche : $status';
  }

  @override
  String get consentAgreed => 'Accepté';

  @override
  String get consentDeclined => 'Refusé';

  @override
  String get consentNotSet => 'Non renseigné';

  @override
  String get consentUnavailable => 'Indisponible';

  @override
  String get editResearchConsent => 'Modifier le consentement à la recherche';

  @override
  String get savingPreferences => 'Enregistrement des préférences...';

  @override
  String get preferencesSaveFailed =>
      'Enregistrement impossible. Les réglages précédents ont été restaurés.';

  @override
  String get displaySettingsSaved => 'Réglages d\'affichage enregistrés';

  @override
  String get inputModeSaved => 'Mode de saisie enregistré';

  @override
  String get showPadModule => 'Afficher le module serviettes';

  @override
  String get showPadModuleHint =>
      'N\'affecte que l\'affichage de la page d\'accueil, pas les données enregistrées';

  @override
  String get showRealtimeBleeding =>
      'Afficher le volume de saignement en temps réel';

  @override
  String get showRealtimeBleedingHint =>
      'Masque uniquement le récapitulatif, sans affecter les enregistrements ni l\'analyse';

  @override
  String get inputMode => 'Mode de saisie';

  @override
  String get inputModeHint =>
      'Le mode précis utilise un curseur pour régler le volume de saignement. Le mode rapide utilise des boutons à toucher pour ajouter.';

  @override
  String get padPrecisionMode => 'Mode précis pour serviettes';

  @override
  String get tamponPrecisionMode => 'Mode précis pour tampons';

  @override
  String get dragSliderInput => 'Faites glisser le curseur pour saisir';

  @override
  String get quickButtonInput => 'Touchez un bouton pour ajouter rapidement';

  @override
  String get padPrecisionPreview => 'Aperçu du mode précis pour serviettes';

  @override
  String get tamponPrecisionPreview => 'Aperçu du mode précis pour tampons';

  @override
  String get previewSpecifications => 'Voir les types et l\'aperçu du volume';

  @override
  String get previewTamponHeight =>
      'Voir les modèles et l\'aperçu du niveau d\'imprégnation';

  @override
  String get previewEnabledEffect => 'Voir le rendu une fois activé';

  @override
  String get padPreviewTitle => 'Serviette · Aperçu du mode précis';

  @override
  String get tamponPreviewTitle => 'Tampon · Aperçu du mode précis';

  @override
  String get precisionEnabledCaption =>
      'La saisie précise est activée. La page d\'accueil utilise les mêmes types et curseurs.';

  @override
  String get tamponPrecisionEnabledCaption =>
      'La saisie précise est activée. Le niveau d\'imprégnation varie selon le volume de saignement.';

  @override
  String get quickModeCaption =>
      'Le mode rapide est actif. Activez le mode précis pour utiliser le curseur sur la page d\'accueil.';

  @override
  String get padUnit => 'mL / serviette';

  @override
  String get tamponUnit => 'mL / tampon';

  @override
  String get padLiner => 'Protège-slip';

  @override
  String get padDay => 'Jour';

  @override
  String get padNight => 'Nuit';

  @override
  String get padPants => 'Culotte menstruelle';

  @override
  String get tamponMini => 'Mini';

  @override
  String get tamponRegular => 'Normal';

  @override
  String get tamponLarge => 'Super';

  @override
  String get tamponSuper => 'Super Plus';

  @override
  String get pad => 'Serviette hygiénique';

  @override
  String get tampon => 'Tampon';

  @override
  String bleedingVolume(Object volume) {
    return 'Volume $volume';
  }

  @override
  String get volumeLow => 'Faible';

  @override
  String get volumeMedium => 'Moyen';

  @override
  String get volumeHigh => 'Élevé';

  @override
  String get preview => 'Aperçu';

  @override
  String get done => 'Terminé';

  @override
  String get submitFeedback => 'Envoyer un commentaire';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get deleteAccountDescription =>
      'La suppression de votre compte vous déconnecte immédiatement. Une nouvelle inscription avec la même adresse e-mail crée un nouveau compte et ne restaure pas les données actuelles.';

  @override
  String get confirmCurrentEmail =>
      'Saisissez votre adresse e-mail actuelle pour confirmer la suppression :';

  @override
  String get confirmEmail => 'Confirmer l\'e-mail';

  @override
  String get deletingAccountState =>
      'Suppression de votre compte et fermeture de la session en cours...';

  @override
  String get cancel => 'Annuler';

  @override
  String get deleting => 'Suppression...';

  @override
  String get confirmDelete => 'Confirmer la suppression';

  @override
  String get confirmDeleteEmailError =>
      'Saisissez l\'adresse e-mail du compte connecté pour confirmer la suppression';

  @override
  String get accountDeleted =>
      'Compte supprimé. Une nouvelle inscription créera un nouveau compte.';

  @override
  String get guestBanner =>
      'Mode invité : l\'encyclopédie est accessible, mais le suivi et l\'analyse nécessitent une connexion.';

  @override
  String get goToLogin => 'Se connecter';

  @override
  String get continueAfterLogin => 'Continuer après connexion';

  @override
  String get loginRequired =>
      'Connectez-vous pour utiliser cette fonctionnalité.';

  @override
  String get loginBenefitDescription =>
      'Connectez-vous pour enregistrer votre suivi quotidien, consulter l\'analyse et synchroniser vos données entre vos appareils.';

  @override
  String get loginBenefitRecords => 'Vos données toujours en sécurité';

  @override
  String get loginBenefitAnalysis => 'Analyse du cycle automatique';

  @override
  String get loginBenefitSync => 'Synchronisation entre appareils';

  @override
  String get browseFirst => 'Jeter un œil d\'abord';

  @override
  String get language => 'Langue';

  @override
  String get languageSystem => 'Système';

  @override
  String get languageZh => 'Chinois';

  @override
  String get languageEn => 'Anglais';

  @override
  String get apiBaseUrl => 'URL de base de l\'API';

  @override
  String get copyTokenHint =>
      'Le client Flutter utilise une authentification par jeton Bearer et ne dépend pas des cookies.';

  @override
  String get loggedOut => 'Déconnectée';

  @override
  String get onboardingTitle => 'Questionnaire d\'accueil';

  @override
  String get onboardingSubtitle =>
      'Le dépôt dispose déjà de toutes les API du questionnaire. Flutter conserve d\'abord une page provisoire, puis pourra suivre le parcours Taro.';

  @override
  String get goToHome => 'Aller à l\'accueil';

  @override
  String get unknown => 'Non renseigné';

  @override
  String get authenticated => 'Connectée';

  @override
  String get notAuthenticated => 'Non connectée';

  @override
  String get useTampon => 'Activer le module tampons';

  @override
  String get refresh => 'Actualiser';

  @override
  String get loading => 'Chargement...';

  @override
  String get retry => 'Réessayer';

  @override
  String get guestGateTitle => 'Connexion requise';

  @override
  String get guestGateDescription =>
      'L\'encyclopédie est publique. Le suivi, l\'analyse et les réglages nécessitent une connexion.';

  @override
  String get backToEncyclopedia => 'Retour à l\'encyclopédie';

  @override
  String get feedbackTitle => 'Commentaires';

  @override
  String get feedbackType => 'Type de problème';

  @override
  String get feedbackBug => 'Bug';

  @override
  String get feedbackExperience => 'Ergonomie';

  @override
  String get feedbackFeature => 'Suggestion de fonctionnalité';

  @override
  String get feedbackContent => 'Contenu';

  @override
  String get feedbackOther => 'Autre';

  @override
  String get feedbackSubmitted => 'Envoyé';

  @override
  String get feedbackDraftRestored => 'Brouillon précédent restauré';

  @override
  String get feedbackDraftHint => 'Le brouillon est enregistré automatiquement';

  @override
  String feedbackDraftSaved(Object time) {
    return 'Brouillon enregistré $time';
  }

  @override
  String get feedbackDescription => 'Description';

  @override
  String get feedbackDescriptionHint =>
      'Décrivez ce que vous avez fait, ce que vous attendiez et ce qui s\'est passé';

  @override
  String get feedbackSpecificHint =>
      'Des détails précis nous aident à enquêter';

  @override
  String get feedbackMinimumHint => 'Saisissez au moins 5 caractères';

  @override
  String get feedbackContact => 'Contact (facultatif)';

  @override
  String get feedbackContactHint => 'E-mail / WeChat / téléphone';

  @override
  String get submitting => 'Envoi...';

  @override
  String get cycleDetail => 'Détails du cycle';

  @override
  String get cycleShareCopied => 'Lien de partage du cycle copié';

  @override
  String get cycleSummaryCopied => 'Résumé du cycle copié';

  @override
  String get copyCycleSummary => 'Copier le résumé du cycle';

  @override
  String get explanationLinkCopied => 'Lien explicatif copié';

  @override
  String get dailyDetails => 'Détails par jour';

  @override
  String get noBleedingDays =>
      'Aucun jour de saignement enregistré pour ce cycle.';

  @override
  String get productSettlement => 'Bilan des produits';

  @override
  String get cycleLoadFailed => 'Impossible de charger les détails du cycle';

  @override
  String daysAndVolume(Object days, Object volume) {
    return '$days jours · $volume mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'Couleur $color · caillots $clot · symptômes $symptoms';
  }

  @override
  String get notRecorded => 'Non renseigné';

  @override
  String get level => 'Niveau';

  @override
  String get distribution => 'Répartition';

  @override
  String get color => 'Couleur';

  @override
  String get clot => 'Caillots';

  @override
  String get distributionAbnormal => 'Répartition atypique';

  @override
  String get colorAbnormal => 'Couleur atypique';

  @override
  String get clotAbnormal => 'Caillots atypiques';

  @override
  String get trendStable => 'La tendance générale est stable';

  @override
  String summaryHighlights(Object highlights) {
    return 'Points clés : $highlights';
  }

  @override
  String get encyclopediaTitle => 'Encyclopédie';

  @override
  String get encyclopediaSubtitle =>
      'Comprendre le volume, les risques et les changements.';

  @override
  String get encyclopediaNote => 'NOTE SANTÉ';

  @override
  String get encyclopediaHeroTitle => 'Y voir clair sur le volume des règles';

  @override
  String get encyclopediaHeroBody =>
      'Le volume des règles peut se comprendre et s\'estimer. C\'est un vrai signal de santé.';

  @override
  String get copiedLink => 'Lien copié';

  @override
  String get collapse => 'Réduire';

  @override
  String get expand => 'Développer';

  @override
  String get keyPoints => 'Points clés';

  @override
  String get redFlags => 'Signaux d\'alerte';

  @override
  String get kbVitalTag => 'Suivi';

  @override
  String get kbVitalTitle => 'Les règles sont un signe vital';

  @override
  String get kbVitalLead =>
      'La durée du cycle, le volume, la couleur, la douleur et le profil des saignements sont autant de signaux.';

  @override
  String get kbVitalBody1 =>
      'Considérez chaque cycle comme un bilan de santé mensuel pour repérer plus tôt des règles abondantes, un risque d\'anémie ou une douleur persistante.';

  @override
  String get kbVitalBody2 =>
      'Un suivi régulier transforme des symptômes flous en données comparables dont vous pouvez parler avec un professionnel de santé.';

  @override
  String get kbVitalBullet1 =>
      'Suivre les changements pour y voir clair, en toute sérénité';

  @override
  String get kbVitalBullet2 =>
      'Les tendances comptent plus qu\'une seule journée inhabituelle';

  @override
  String get kbVitalBullet3 => 'Une description claire aide à mieux décider';

  @override
  String get kbNormalTag => 'Les bases';

  @override
  String get kbNormalTitle =>
      'Connaître les valeurs habituelles pour repérer les changements';

  @override
  String get kbNormalLead =>
      'Les règles, ce n\'est pas seulement savoir si elles arrivent.';

  @override
  String get kbNormalBody =>
      'Observez ensemble la durée du cycle, la durée des règles, le volume, les caillots, la couleur et la douleur. Les changements soudains méritent votre attention.';

  @override
  String get kbNormalBullet1 =>
      'Des cycles de 21 à 35 jours sont courants ; c\'est votre propre rythme qui compte';

  @override
  String get kbNormalBullet2 =>
      'Les règles durent généralement 3 à 7 jours ; des saignements au-delà de 8 jours sont prolongés et doivent alerter';

  @override
  String get kbNormalBullet3 =>
      '20 à 80 mL par cycle est courant ; beaucoup plus peut signaler un risque';

  @override
  String get kbNormalBullet4 =>
      'Des caillots volumineux fréquents, de la fatigue, des vertiges ou des fuites nocturnes méritent d\'être notés';

  @override
  String get kbRiskTag => 'Risque';

  @override
  String get kbRiskTitle =>
      'Les règles abondantes passent facilement inaperçues';

  @override
  String get kbRiskLead =>
      'Un flux abondant n\'est pas signe de bonne santé et ne doit pas être ignoré.';

  @override
  String get kbRiskBody =>
      'Soyez attentive si vous devez changer souvent de protection, si votre sommeil ou votre travail en pâtit, ou si une fatigue et des vertiges apparaissent.';

  @override
  String get kbRiskFlag1 =>
      'Imbiber une serviette ou un tampon toutes les heures pendant plusieurs heures';

  @override
  String get kbRiskFlag2 =>
      'Devoir se changer la nuit ou combiner plusieurs protections';

  @override
  String get kbRiskFlag3 =>
      'Saignements de plus de 7 jours qui perturbent le quotidien';

  @override
  String get kbRiskFlag4 => 'Fatigue, vertiges, palpitations ou essoufflement';

  @override
  String get kbTrackTag => 'Check-list';

  @override
  String get kbTrackTitle => 'Suivre 6 dimensions utiles';

  @override
  String get kbTrackLead => 'Un suivi réduit mais régulier suffit.';

  @override
  String get kbTrackBody =>
      'Ces dimensions permettent l\'analyse des tendances et les alertes de risque.';

  @override
  String get kbTrackBullet1 => 'Date de début, date de fin et durée';

  @override
  String get kbTrackBullet2 =>
      'Volume quotidien ou fréquence de changement de protection';

  @override
  String get kbTrackBullet3 => 'Couleur et caillots';

  @override
  String get kbTrackBullet4 =>
      'Intensité de la douleur et prise de médicaments';

  @override
  String get kbTrackBullet5 => 'Saignements en dehors des règles';

  @override
  String get kbTrackBullet6 => 'Changements d\'énergie et de sommeil';

  @override
  String get homeSubtitleActive =>
      'Suivi jour par jour. Les brouillons sont enregistrés automatiquement.';

  @override
  String get firstDayGuide =>
      'Nous vous avons amenée à votre date de début la plus récente. Renseignez d\'abord ce jour.';

  @override
  String get earliestDateReached => 'Date la plus ancienne atteinte';

  @override
  String get todayReached => 'Vous êtes déjà à aujourd\'hui';

  @override
  String deletedEvent(Object target) {
    return '$target supprimé';
  }

  @override
  String get undo => 'Annuler';

  @override
  String get editEvent => 'Modifier l\'événement';

  @override
  String get padType => 'Type de serviette';

  @override
  String get tamponModel => 'Modèle de tampon';

  @override
  String get clotType => 'Type de caillot';

  @override
  String get smallClot => 'Petit caillot';

  @override
  String get largeClot => 'Gros caillot';

  @override
  String get delete => 'Supprimer';

  @override
  String get saveChanges => 'Enregistrer les modifications';

  @override
  String get recordSaved => 'Enregistrement sauvegardé';

  @override
  String get recordSaveFailedDraftKept =>
      'Envoi impossible. Vos modifications sont conservées dans votre brouillon local.';

  @override
  String get recentDays => '14 derniers jours';

  @override
  String get dateStripHint =>
      'Touchez une date pour changer. Les points indiquent la couleur, les nombres le volume.';

  @override
  String get previousDay => 'Jour précédent';

  @override
  String get nextDay => 'Jour suivant';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get switching => 'Changement';

  @override
  String get todayLimit => 'Aujourd\'hui atteint';

  @override
  String get markColorAndClots => 'Indiquer la couleur et les caillots';

  @override
  String get colorAndSymptoms => 'Couleur et symptômes';

  @override
  String get addSmallClot => '+ Petit caillot';

  @override
  String get addLargeClot => '+ Gros caillot';

  @override
  String get recordedItems => 'Éléments enregistrés';

  @override
  String get todayRecords => 'Saisies du jour';

  @override
  String get noRecordsToday => 'Aucune saisie pour aujourd\'hui.';

  @override
  String get saveRecord => 'Enregistrer';

  @override
  String get synced => 'Synchronisé';

  @override
  String symptomEvent(Object name) {
    return 'Symptôme · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'Serviette · $type · $volume mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'Tampon · $model · $volume mL';
  }

  @override
  String quotedEvent(Object name) {
    return '« $name »';
  }

  @override
  String get symptom => 'Symptôme';

  @override
  String get padRecord => 'Saisie serviette';

  @override
  String get tamponRecord => 'Saisie tampon';

  @override
  String get colorPink => 'Rose';

  @override
  String get colorRed => 'Rouge';

  @override
  String get colorRust => 'Rouille';

  @override
  String get colorDark => 'Rouge foncé';

  @override
  String get colorBrown => 'Marron';

  @override
  String get draftPending => 'Brouillon non envoyé';

  @override
  String todayTotal(Object volume) {
    return 'Total du jour $volume mL';
  }

  @override
  String get realtimeVolumeHidden => 'Volume en temps réel masqué';

  @override
  String get clotEstimate => 'Estimation des caillots';

  @override
  String get syncing => 'Synchronisation';

  @override
  String draftSavedAt(Object time) {
    return 'Brouillon enregistré $time';
  }

  @override
  String syncedAt(Object time) {
    return 'Synchronisé $time';
  }

  @override
  String get cloudRecord => 'Enregistrement dans le cloud';

  @override
  String get quickInput => 'Ajout rapide';

  @override
  String get additionalInput => 'Ajouter plus';

  @override
  String get precisionInputHint =>
      'Faites glisser pour choisir une valeur précise en mL.';

  @override
  String get quickInputHint =>
      'Touchez une valeur prédéfinie pour l\'ajouter rapidement.';

  @override
  String addVolume(Object volume) {
    return 'Ajouter $volume mL';
  }

  @override
  String get tapToAdd => 'Touchez pour ajouter';

  @override
  String get reviewBeforeSubmit => 'Vérifier avant l\'envoi';

  @override
  String get submitAndStart => 'Envoyer et commencer le suivi';

  @override
  String completedProgress(Object current, Object total) {
    return 'Terminé $current/$total';
  }

  @override
  String get previousQuestion => 'Précédent';

  @override
  String get skip => 'Passer';

  @override
  String get nextQuestion => 'Suivant';

  @override
  String get submittingShort => 'Envoi';

  @override
  String get searchAndSelect => 'Rechercher et sélectionner';

  @override
  String get uncertain => 'Je ne sais pas';

  @override
  String get uncertainOrForgot => 'Je ne sais pas / je ne m\'en souviens pas';

  @override
  String get preferNotToSay => 'Je préfère ne pas répondre';

  @override
  String get selectDate => 'Choisir une date';

  @override
  String get exactDate => 'Date exacte';

  @override
  String get yearMonthOnly => 'Année et mois uniquement';

  @override
  String get year => 'Année';

  @override
  String get month => 'Mois';

  @override
  String get analysisSubtitleActive =>
      'Consultez les risques et l\'évolution de vos cycles.';

  @override
  String loadFailedWithError(Object error) {
    return 'Chargement impossible : $error';
  }

  @override
  String get priorityRisks => 'Risques prioritaires';

  @override
  String get allCycles => 'Tous les cycles';

  @override
  String get cycles => 'Cycles';

  @override
  String get noCycles => 'Aucun cycle à analyser pour le moment.';

  @override
  String get moreCycles => 'Plus de cycles';

  @override
  String get riskLinkCopied => 'Lien de référence copié';

  @override
  String get sharing => 'Partage...';

  @override
  String get share => 'Partager';

  @override
  String get scoreUnit => 'pts';

  @override
  String get regularity => 'Régularité';

  @override
  String get recentCycle => 'Cycle récent';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · $days jours · $volume mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · intervalle de $days jours';
  }

  @override
  String get sourceAcogVital => 'ACOG : le cycle menstruel, un signe vital';

  @override
  String get sourceMayoCycle => 'Mayo Clinic : les bases du cycle menstruel';

  @override
  String get sourceCdcHeavy => 'CDC : saignements menstruels abondants';

  @override
  String get sourceNhsHeavy => 'NHS : règles abondantes';

  @override
  String get sourceMayoHeavy =>
      'Mayo Clinic : saignements menstruels abondants';

  @override
  String get sourceWhoEndometriosis => 'OMS : endométriose';

  @override
  String get ritualRecordSavedTitle => 'Enregistré';

  @override
  String get ritualRecordSavedBody =>
      'Les données de votre corps pour aujourd\'hui sont enregistrées en toute sécurité.';

  @override
  String get ritualFirstRecordTitle => 'Votre premier enregistrement';

  @override
  String get ritualFirstRecordBody =>
      'C\'est ici que commencent les données de votre corps. Continuez, et des tendances apparaîtront.';

  @override
  String get ritualOnboardingTitle => 'Votre profil corporel est prêt';

  @override
  String get ritualOnboardingBody =>
      'Désormais, chaque saisie vous aide à vous connaître un peu mieux.';

  @override
  String get suggestEntry => 'Proposer une idée';

  @override
  String get suggestBody =>
      'Quelque chose vous gêne, ou une fonctionnalité vous manque ? L\'équipe lit chaque message.';

  @override
  String get suggestHint => 'Décrivez votre idée ou le problème rencontré…';

  @override
  String get suggestSend => 'Envoyer';

  @override
  String get suggestThanks =>
      'Votre suggestion est bien arrivée à l\'équipe. Nous les lisons toutes.';

  @override
  String get suggestFailed => 'L\'envoi a échoué. Veuillez réessayer.';
}
