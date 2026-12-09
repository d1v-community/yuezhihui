// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline =>
      'Logowanie przez e-mail, pierwsze kroki i codzienne notowanie.';

  @override
  String get connecting => 'Łączenie...';

  @override
  String get continueAction => 'Dalej';

  @override
  String get login => 'Zaloguj się';

  @override
  String get logout => 'Wyloguj się';

  @override
  String get email => 'E-mail';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'Wyślij kod';

  @override
  String get verificationCode => 'Kod weryfikacyjny';

  @override
  String get verifyAndLogin => 'Zweryfikuj i zaloguj';

  @override
  String get resendCode => 'Wyślij ponownie';

  @override
  String get verifyEmail => 'Zweryfikuj e-mail';

  @override
  String get enterEmail => 'Wpisz e-mail';

  @override
  String get editEmail => 'Zmień';

  @override
  String get clearEmail => 'Wyczyść e-mail';

  @override
  String get enterCode => 'Wpisz kod weryfikacyjny';

  @override
  String get codePlaceholder => 'Wpisz 6-cyfrowy kod';

  @override
  String get pasteCode => 'Wklej kod';

  @override
  String get resendAvailable => 'Możesz wysłać kod ponownie';

  @override
  String resendCountdown(int seconds) {
    return 'Wyślij ponownie za $seconds s';
  }

  @override
  String get devCode => 'Kod weryfikacyjny (tryb deweloperski)';

  @override
  String get codeCopied => 'Skopiowano kod weryfikacyjny';

  @override
  String get copyCode => 'Kopiuj kod';

  @override
  String get fillAndLogin => 'Wpisz i zaloguj';

  @override
  String get browseEncyclopedia => 'Przeglądaj bazę wiedzy';

  @override
  String get codeResent => 'Wysłano nowy kod weryfikacyjny';

  @override
  String get clipboardCodeMissing => 'Schowek nie zawiera 6-cyfrowego kodu';

  @override
  String get emailCodeLogin => 'Zaloguj się kodem z e-maila';

  @override
  String get codeSentDescription =>
      'Wysłaliśmy 6-cyfrowy kod weryfikacyjny na Twój e-mail.';

  @override
  String get verificationStep => 'Weryfikacja';

  @override
  String get sendCodeFailed =>
      'Nie udało się wysłać kodu weryfikacyjnego. Spróbuj ponownie.';

  @override
  String get invalidOrExpiredCode =>
      'Kod weryfikacyjny jest nieprawidłowy lub wygasł.';

  @override
  String get loginFailed => 'Nie udało się zalogować. Spróbuj ponownie.';

  @override
  String get unexpectedError => 'Coś poszło nie tak. Spróbuj ponownie.';

  @override
  String get codeSentHint => 'Na ten adres e-mail wysłano kod.';

  @override
  String get marketingHint => 'Nie wysyłamy e-maili marketingowych.';

  @override
  String get invalidEmail => 'Wpisz prawidłowy adres e-mail.';

  @override
  String get invalidCode => 'Wpisz 6-cyfrowy kod.';

  @override
  String get loadFailed => 'Nie udało się wczytać. Spróbuj ponownie.';

  @override
  String get homeTab => 'Dziś';

  @override
  String get analysisTab => 'Analiza';

  @override
  String get encyclopediaTab => 'Wiedza';

  @override
  String get settingsTab => 'Ustawienia';

  @override
  String get homeTitle => 'Codzienne notowanie';

  @override
  String get homeSubtitle =>
      'Zachowuje jasny układ kart i delikatne tło z aplikacji Taro.';

  @override
  String get openOnboarding => 'Kontynuuj pierwsze kroki';

  @override
  String get viewAnalysis => 'Zobacz analizę';

  @override
  String get todaySummary => 'Dziś';

  @override
  String get signedInAs => 'Zalogowano jako';

  @override
  String get analysisTitle => 'Analiza';

  @override
  String get analysisSubtitle =>
      'Wpisy są grupowane w cykle z trendami i sygnałami ryzyka.';

  @override
  String get startAnalysis => 'Rozpocznij analizę';

  @override
  String get healthScore => 'Wynik zdrowia';

  @override
  String get cycleCount => 'Liczba cykli';

  @override
  String get trend => 'Trend';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get settingsSubtitle => 'Konto, prywatność i preferencje notowania.';

  @override
  String get signedInAccount => 'Zalogowane konto';

  @override
  String get accountSection => 'Konto';

  @override
  String get privacyLanguageSection => 'Prywatność i język';

  @override
  String get recordDisplaySection => 'Wyświetlanie';

  @override
  String get supportFeedbackSection => 'Pomoc i opinie';

  @override
  String get nickname => 'Pseudonim';

  @override
  String get nicknameSaved => 'Zapisano pseudonim';

  @override
  String get saving => 'Zapisywanie...';

  @override
  String get saveNickname => 'Zapisz pseudonim';

  @override
  String get tamponHabit => 'Używam tamponów';

  @override
  String get tamponHabitHint =>
      'Synchronizuje się z kontem i decyduje, czy tampony są widoczne na stronie głównej';

  @override
  String get showTamponRecords => 'Pokaż tampony';

  @override
  String get hideTamponRecords => 'Ukryj tampony';

  @override
  String researchConsent(Object status) {
    return 'Zgoda na badania: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'Status zgody na badania: $status';
  }

  @override
  String get consentAgreed => 'Wyrażona';

  @override
  String get consentDeclined => 'Odmowa';

  @override
  String get consentNotSet => 'Nie ustawiono';

  @override
  String get consentUnavailable => 'Niedostępne';

  @override
  String get editResearchConsent => 'Zmień zgodę na badania';

  @override
  String get savingPreferences => 'Zapisywanie preferencji...';

  @override
  String get preferencesSaveFailed =>
      'Nie udało się zapisać. Przywrócono poprzednie ustawienia.';

  @override
  String get displaySettingsSaved => 'Zapisano ustawienia wyświetlania';

  @override
  String get inputModeSaved => 'Zapisano sposób wprowadzania';

  @override
  String get showPadModule => 'Pokaż moduł podpasek';

  @override
  String get showPadModuleHint =>
      'Wpływa tylko na stronę główną, nie na zapisane wpisy';

  @override
  String get showRealtimeBleeding => 'Pokaż bieżącą ilość krwawienia';

  @override
  String get showRealtimeBleedingHint =>
      'Ukrywa tylko podsumowanie, nie wpływa na wpisy ani analizę';

  @override
  String get inputMode => 'Tryb wprowadzania';

  @override
  String get inputModeHint =>
      'W trybie precyzyjnym ilość krwawienia ustawiasz suwakiem. W trybie szybkim dodajesz ją, stukając w przyciski.';

  @override
  String get padPrecisionMode => 'Tryb precyzyjny podpasek';

  @override
  String get tamponPrecisionMode => 'Tryb precyzyjny tamponów';

  @override
  String get dragSliderInput => 'Przesuń suwak, aby zanotować';

  @override
  String get quickButtonInput => 'Stuknij przycisk, aby szybko dodać';

  @override
  String get padPrecisionPreview => 'Podgląd trybu precyzyjnego podpasek';

  @override
  String get tamponPrecisionPreview => 'Podgląd trybu precyzyjnego tamponów';

  @override
  String get previewSpecifications => 'Zobacz rozmiary i podgląd ilości';

  @override
  String get previewTamponHeight => 'Zobacz rozmiar i podgląd nasiąknięcia';

  @override
  String get previewEnabledEffect => 'Podgląd włączonego trybu';

  @override
  String get padPreviewTitle => 'Podpaska · Podgląd trybu precyzyjnego';

  @override
  String get tamponPreviewTitle => 'Tampon · Podgląd trybu precyzyjnego';

  @override
  String get precisionEnabledCaption =>
      'Tryb precyzyjny jest włączony. Strona główna używa tych samych rozmiarów i suwaka.';

  @override
  String get tamponPrecisionEnabledCaption =>
      'Tryb precyzyjny jest włączony. Poziom nasiąknięcia zmienia się wraz z ilością krwawienia.';

  @override
  String get quickModeCaption =>
      'Aktywny jest tryb szybki. Włącz tryb precyzyjny, aby używać suwaka na stronie głównej.';

  @override
  String get padUnit => 'mL / podpaska';

  @override
  String get tamponUnit => 'mL / tampon';

  @override
  String get padLiner => 'Wkładka';

  @override
  String get padDay => 'Na dzień';

  @override
  String get padNight => 'Na noc';

  @override
  String get padPants => 'Majtki menstruacyjne';

  @override
  String get tamponMini => 'Mini';

  @override
  String get tamponRegular => 'Normal';

  @override
  String get tamponLarge => 'Super';

  @override
  String get tamponSuper => 'Super Plus';

  @override
  String get pad => 'Podpaska';

  @override
  String get tampon => 'Tampon';

  @override
  String bleedingVolume(Object volume) {
    return 'Ilość $volume';
  }

  @override
  String get volumeLow => 'Mała';

  @override
  String get volumeMedium => 'Średnia';

  @override
  String get volumeHigh => 'Duża';

  @override
  String get preview => 'Podgląd';

  @override
  String get done => 'Gotowe';

  @override
  String get submitFeedback => 'Wyślij opinię';

  @override
  String get deleteAccount => 'Usuń konto';

  @override
  String get deleteAccountDescription =>
      'Usunięcie konta natychmiast Cię wyloguje. Ponowna rejestracja na ten sam e-mail utworzy nowe konto i nie przywróci obecnych danych.';

  @override
  String get confirmCurrentEmail =>
      'Wpisz swój obecny e-mail, aby potwierdzić usunięcie:';

  @override
  String get confirmEmail => 'Potwierdź e-mail';

  @override
  String get deletingAccountState =>
      'Usuwanie konta i kończenie bieżącej sesji...';

  @override
  String get cancel => 'Anuluj';

  @override
  String get deleting => 'Usuwanie...';

  @override
  String get confirmDelete => 'Potwierdź usunięcie';

  @override
  String get confirmDeleteEmailError =>
      'Wpisz e-mail, na który jesteś zalogowana, aby potwierdzić usunięcie';

  @override
  String get accountDeleted =>
      'Konto zostało usunięte. Ponowna rejestracja utworzy nowe konto.';

  @override
  String get guestBanner =>
      'Tryb gościa: baza wiedzy jest dostępna, ale notowanie i analiza wymagają zalogowania.';

  @override
  String get goToLogin => 'Zaloguj się';

  @override
  String get continueAfterLogin => 'Kontynuuj po zalogowaniu';

  @override
  String get loginRequired => 'Zaloguj się, aby korzystać z tej funkcji.';

  @override
  String get loginBenefitDescription =>
      'Zaloguj się, aby zapisywać codzienne wpisy, oglądać analizy i synchronizować dane między urządzeniami.';

  @override
  String get loginBenefitRecords => 'Bezpieczne przechowywanie wpisów';

  @override
  String get loginBenefitAnalysis => 'Automatyczna analiza cyklu';

  @override
  String get loginBenefitSync => 'Synchronizacja między urządzeniami';

  @override
  String get browseFirst => 'Najpierw się rozejrzę';

  @override
  String get language => 'Język';

  @override
  String get languageSystem => 'Systemowy';

  @override
  String get languageZh => 'Chiński';

  @override
  String get languageEn => 'Angielski';

  @override
  String get apiBaseUrl => 'Bazowy adres URL API';

  @override
  String get copyTokenHint =>
      'Klient Flutter używa uwierzytelniania tokenem Bearer i nie korzysta z plików cookie.';

  @override
  String get loggedOut => 'Wylogowano';

  @override
  String get onboardingTitle => 'Pierwsze kroki';

  @override
  String get onboardingSubtitle =>
      'Repozytorium ma już pełne API do pierwszych kroków. Flutter najpierw pokazuje stronę zastępczą, a potem może odwzorować przepływ z Taro.';

  @override
  String get goToHome => 'Przejdź do strony głównej';

  @override
  String get unknown => 'Nie ustawiono';

  @override
  String get authenticated => 'Zalogowano';

  @override
  String get notAuthenticated => 'Wylogowano';

  @override
  String get useTampon => 'Włącz moduł tamponów';

  @override
  String get refresh => 'Odśwież';

  @override
  String get loading => 'Wczytywanie...';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get guestGateTitle => 'Wymagane logowanie';

  @override
  String get guestGateDescription =>
      'Baza wiedzy jest publiczna. Notowanie, analiza i ustawienia wymagają zalogowania.';

  @override
  String get backToEncyclopedia => 'Wróć do bazy wiedzy';

  @override
  String get feedbackTitle => 'Opinia';

  @override
  String get feedbackType => 'Rodzaj zgłoszenia';

  @override
  String get feedbackBug => 'Błąd';

  @override
  String get feedbackExperience => 'Wygoda użytkowania';

  @override
  String get feedbackFeature => 'Prośba o funkcję';

  @override
  String get feedbackContent => 'Treść';

  @override
  String get feedbackOther => 'Inne';

  @override
  String get feedbackSubmitted => 'Wysłano';

  @override
  String get feedbackDraftRestored => 'Przywrócono poprzedni szkic';

  @override
  String get feedbackDraftHint => 'Szkic zapisuje się automatycznie';

  @override
  String feedbackDraftSaved(Object time) {
    return 'Szkic zapisany $time';
  }

  @override
  String get feedbackDescription => 'Opis';

  @override
  String get feedbackDescriptionHint =>
      'Opisz, co zrobiłaś, czego się spodziewałaś i co się stało';

  @override
  String get feedbackSpecificHint =>
      'Konkretne szczegóły pomogą nam to sprawdzić';

  @override
  String get feedbackMinimumHint => 'Wpisz co najmniej 5 znaków';

  @override
  String get feedbackContact => 'Kontakt (opcjonalnie)';

  @override
  String get feedbackContactHint => 'E-mail / WeChat / telefon';

  @override
  String get submitting => 'Wysyłanie...';

  @override
  String get cycleDetail => 'Szczegóły cyklu';

  @override
  String get cycleShareCopied => 'Skopiowano ścieżkę udostępniania cyklu';

  @override
  String get cycleSummaryCopied => 'Skopiowano podsumowanie cyklu';

  @override
  String get copyCycleSummary => 'Kopiuj podsumowanie cyklu';

  @override
  String get explanationLinkCopied => 'Skopiowano link z wyjaśnieniem';

  @override
  String get dailyDetails => 'Szczegóły dzienne';

  @override
  String get noBleedingDays => 'W tym cyklu nie zanotowano dni krwawienia.';

  @override
  String get productSettlement => 'Podsumowanie produktów';

  @override
  String get cycleLoadFailed => 'Nie udało się wczytać szczegółów cyklu';

  @override
  String daysAndVolume(Object days, Object volume) {
    return '$days dni · ${volume}mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'Kolor $color · skrzepy $clot · objawy $symptoms';
  }

  @override
  String get notRecorded => 'Nie zanotowano';

  @override
  String get level => 'Poziom';

  @override
  String get distribution => 'Rozkład';

  @override
  String get color => 'Kolor';

  @override
  String get clot => 'Skrzepy';

  @override
  String get distributionAbnormal => 'Nietypowy rozkład';

  @override
  String get colorAbnormal => 'Nietypowy kolor';

  @override
  String get clotAbnormal => 'Nietypowe skrzepy';

  @override
  String get trendStable => 'Ogólny trend jest stabilny';

  @override
  String summaryHighlights(Object highlights) {
    return 'Na uwagę zasługuje: $highlights';
  }

  @override
  String get encyclopediaTitle => 'Baza wiedzy';

  @override
  String get encyclopediaSubtitle =>
      'Zrozum ilość krwawienia, ryzyka i zmiany.';

  @override
  String get encyclopediaNote => 'WSKAZÓWKA ZDROWOTNA';

  @override
  String get encyclopediaHeroTitle => 'Ilość krwawienia – jasno i czytelnie';

  @override
  String get encyclopediaHeroBody =>
      'Ilość krwawienia można zrozumieć i oszacować. To prawdziwy sygnał zdrowotny.';

  @override
  String get copiedLink => 'Skopiowano link';

  @override
  String get collapse => 'Zwiń';

  @override
  String get expand => 'Rozwiń';

  @override
  String get keyPoints => 'Najważniejsze';

  @override
  String get redFlags => 'Sygnały ostrzegawcze';

  @override
  String get kbVitalTag => 'Notowanie';

  @override
  String get kbVitalTitle => 'Miesiączka to parametr życiowy';

  @override
  String get kbVitalLead =>
      'Długość cyklu, ilość krwawienia, kolor, ból i wzorce krwawień – wszystko to niesie informacje.';

  @override
  String get kbVitalBody1 =>
      'Traktuj każdą miesiączkę jak comiesięczny obraz zdrowia, aby wcześniej zauważyć obfite krwawienia, ryzyko anemii lub uporczywy ból.';

  @override
  String get kbVitalBody2 =>
      'Regularne notowanie zamienia niejasne objawy w porównywalne dane, które możesz omówić z lekarzem.';

  @override
  String get kbVitalBullet1 =>
      'Notuj zmiany, by widzieć je wyraźnie, bez niepokoju';

  @override
  String get kbVitalBullet2 => 'Wzorce są ważniejsze niż jeden nietypowy dzień';

  @override
  String get kbVitalBullet3 => 'Jasne opisy pomagają podejmować lepsze decyzje';

  @override
  String get kbNormalTag => 'Podstawy';

  @override
  String get kbNormalTitle => 'Poznaj typowy zakres, aby zauważać zmiany';

  @override
  String get kbNormalLead =>
      'Miesiączka to coś więcej niż to, czy w ogóle przychodzi.';

  @override
  String get kbNormalBody =>
      'Patrz łącznie na termin, czas trwania, ilość, skrzepy, kolor i ból. Nagłe zmiany zasługują na uwagę.';

  @override
  String get kbNormalBullet1 =>
      'Cykle trwające 21–35 dni są typowe; najważniejszy jest Twój własny wzorzec';

  @override
  String get kbNormalBullet2 =>
      'Miesiączka trwa zwykle 3–7 dni; krwawienie dłuższe niż 8 dni jest przedłużone i wymaga uwagi';

  @override
  String get kbNormalBullet3 =>
      '20–80 mL na cykl to typowa ilość; znacznie więcej może oznaczać ryzyko';

  @override
  String get kbNormalBullet4 =>
      'Częste duże skrzepy, zmęczenie, zawroty głowy lub przeciekanie w nocy warto notować';

  @override
  String get kbRiskTag => 'Ryzyko';

  @override
  String get kbRiskTitle => 'Obfite krwawienie łatwo przeoczyć';

  @override
  String get kbRiskLead =>
      'Obfita miesiączka nie jest oznaką lepszego zdrowia i nie należy jej ignorować.';

  @override
  String get kbRiskBody =>
      'Zwróć uwagę, jeśli musisz często zmieniać produkty, zaburzony jest sen lub praca albo pojawia się zmęczenie i zawroty głowy.';

  @override
  String get kbRiskFlag1 =>
      'Przemakanie podpaski lub tamponu co godzinę przez kilka godzin';

  @override
  String get kbRiskFlag2 =>
      'Zmienianie produktów w nocy lub łączenie kilku naraz';

  @override
  String get kbRiskFlag3 =>
      'Krwawienie dłuższe niż 7 dni, które utrudnia codzienne życie';

  @override
  String get kbRiskFlag4 =>
      'Zmęczenie, zawroty głowy, kołatanie serca lub duszność';

  @override
  String get kbTrackTag => 'Lista kontrolna';

  @override
  String get kbTrackTitle => 'Notuj 6 przydatnych aspektów';

  @override
  String get kbTrackLead => 'Wystarczy niewielki, regularny zestaw wpisów.';

  @override
  String get kbTrackBody =>
      'Te aspekty umożliwiają analizę trendów i sygnały ryzyka.';

  @override
  String get kbTrackBullet1 => 'Data rozpoczęcia, zakończenia i czas trwania';

  @override
  String get kbTrackBullet2 =>
      'Dzienna ilość lub częstotliwość zmiany produktów';

  @override
  String get kbTrackBullet3 => 'Kolor i skrzepy';

  @override
  String get kbTrackBullet4 => 'Nasilenie bólu i przyjmowane leki';

  @override
  String get kbTrackBullet5 => 'Krwawienia poza miesiączką';

  @override
  String get kbTrackBullet6 => 'Zmiany energii i snu';

  @override
  String get homeSubtitleActive =>
      'Notuj codziennie. Szkice zapisują się automatycznie.';

  @override
  String get firstDayGuide =>
      'Przeniesiono do Twojej ostatniej daty rozpoczęcia. Najpierw zanotuj ten dzień.';

  @override
  String get earliestDateReached => 'Osiągnięto najwcześniejszą datę';

  @override
  String get todayReached => 'Jesteś już na dzisiejszym dniu';

  @override
  String deletedEvent(Object target) {
    return 'Usunięto: $target';
  }

  @override
  String get undo => 'Cofnij';

  @override
  String get editEvent => 'Edytuj wpis';

  @override
  String get padType => 'Rodzaj podpaski';

  @override
  String get tamponModel => 'Rozmiar tamponu';

  @override
  String get clotType => 'Rodzaj skrzepu';

  @override
  String get smallClot => 'Mały skrzep';

  @override
  String get largeClot => 'Duży skrzep';

  @override
  String get delete => 'Usuń';

  @override
  String get saveChanges => 'Zapisz zmiany';

  @override
  String get recordSaved => 'Zapisano wpis';

  @override
  String get recordSaveFailedDraftKept =>
      'Nie udało się wysłać. Zmiany pozostają w lokalnym szkicu.';

  @override
  String get recentDays => 'Ostatnie 14 dni';

  @override
  String get dateStripHint =>
      'Stuknij datę, aby ją zmienić. Kropki pokazują kolor, liczby – ilość.';

  @override
  String get previousDay => 'Poprzedni dzień';

  @override
  String get nextDay => 'Następny dzień';

  @override
  String get today => 'Dziś';

  @override
  String get switching => 'Przełączanie';

  @override
  String get todayLimit => 'To już dziś';

  @override
  String get markColorAndClots => 'Zaznacz kolor i skrzepy';

  @override
  String get colorAndSymptoms => 'Kolor i objawy';

  @override
  String get addSmallClot => '+ Mały skrzep';

  @override
  String get addLargeClot => '+ Duży skrzep';

  @override
  String get recordedItems => 'Zanotowane pozycje';

  @override
  String get todayRecords => 'Dzisiejsze wpisy';

  @override
  String get noRecordsToday => 'Brak wpisów na dziś.';

  @override
  String get saveRecord => 'Zapisz wpis';

  @override
  String get synced => 'Zsynchronizowano';

  @override
  String symptomEvent(Object name) {
    return 'Objaw · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'Podpaska · $type · ${volume}mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'Tampon · $model · ${volume}mL';
  }

  @override
  String quotedEvent(Object name) {
    return '„$name”';
  }

  @override
  String get symptom => 'Objaw';

  @override
  String get padRecord => 'Wpis podpaski';

  @override
  String get tamponRecord => 'Wpis tamponu';

  @override
  String get colorPink => 'Różowy';

  @override
  String get colorRed => 'Czerwony';

  @override
  String get colorRust => 'Rdzawy';

  @override
  String get colorDark => 'Ciemnoczerwony';

  @override
  String get colorBrown => 'Brązowy';

  @override
  String get draftPending => 'Szkic oczekuje';

  @override
  String todayTotal(Object volume) {
    return 'Dziś łącznie ${volume}mL';
  }

  @override
  String get realtimeVolumeHidden => 'Bieżąca ilość ukryta';

  @override
  String get clotEstimate => 'Szacunek skrzepów';

  @override
  String get syncing => 'Synchronizacja';

  @override
  String draftSavedAt(Object time) {
    return 'Szkic zapisany $time';
  }

  @override
  String syncedAt(Object time) {
    return 'Zsynchronizowano $time';
  }

  @override
  String get cloudRecord => 'Wpis w chmurze';

  @override
  String get quickInput => 'Szybkie dodawanie';

  @override
  String get additionalInput => 'Dodaj więcej';

  @override
  String get precisionInputHint => 'Przesuń, aby wybrać dokładną wartość w mL.';

  @override
  String get quickInputHint => 'Stuknij gotową wartość, aby szybko dodać.';

  @override
  String addVolume(Object volume) {
    return 'Dodaj ${volume}mL';
  }

  @override
  String get tapToAdd => 'Stuknij, aby dodać';

  @override
  String get reviewBeforeSubmit => 'Sprawdź przed wysłaniem';

  @override
  String get submitAndStart => 'Wyślij i zacznij notować';

  @override
  String completedProgress(Object current, Object total) {
    return 'Ukończono $current/$total';
  }

  @override
  String get previousQuestion => 'Wstecz';

  @override
  String get skip => 'Pomiń';

  @override
  String get nextQuestion => 'Dalej';

  @override
  String get submittingShort => 'Wysyłanie';

  @override
  String get searchAndSelect => 'Wyszukaj i wybierz';

  @override
  String get uncertain => 'Nie wiem';

  @override
  String get uncertainOrForgot => 'Nie wiem / nie pamiętam';

  @override
  String get preferNotToSay => 'Wolę nie mówić';

  @override
  String get selectDate => 'Wybierz datę';

  @override
  String get exactDate => 'Dokładna data';

  @override
  String get yearMonthOnly => 'Tylko rok i miesiąc';

  @override
  String get year => 'Rok';

  @override
  String get month => 'Miesiąc';

  @override
  String get analysisSubtitleActive => 'Przejrzyj ryzyka i zmiany w cyklu.';

  @override
  String loadFailedWithError(Object error) {
    return 'Nie udało się wczytać: $error';
  }

  @override
  String get priorityRisks => 'Najważniejsze ryzyka';

  @override
  String get allCycles => 'Wszystkie cykle';

  @override
  String get cycles => 'Cykle';

  @override
  String get noCycles => 'Brak cykli do analizy.';

  @override
  String get moreCycles => 'Więcej cykli';

  @override
  String get riskLinkCopied => 'Skopiowano link do źródła';

  @override
  String get sharing => 'Udostępnianie...';

  @override
  String get share => 'Udostępnij';

  @override
  String get scoreUnit => 'pkt';

  @override
  String get regularity => 'Regularność';

  @override
  String get recentCycle => 'Ostatni cykl';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · $days dni · ${volume}mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · odstęp $days dni';
  }

  @override
  String get sourceAcogVital => 'ACOG: Cykl miesiączkowy jako parametr życiowy';

  @override
  String get sourceMayoCycle => 'Mayo Clinic: Podstawy cyklu miesiączkowego';

  @override
  String get sourceCdcHeavy => 'CDC: Obfite krwawienie miesiączkowe';

  @override
  String get sourceNhsHeavy => 'NHS: Obfite miesiączki';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic: Obfite krwawienie miesiączkowe';

  @override
  String get sourceWhoEndometriosis => 'WHO: Endometrioza';

  @override
  String get ritualRecordSavedTitle => 'Zanotowano';

  @override
  String get ritualRecordSavedBody =>
      'Dzisiejsze dane o Twoim ciele są bezpiecznie zapisane.';

  @override
  String get ritualFirstRecordTitle => 'Twój pierwszy wpis';

  @override
  String get ritualFirstRecordBody =>
      'Tu zaczynają się dane o Twoim ciele. Notuj dalej, a pojawią się wzorce.';

  @override
  String get ritualOnboardingTitle => 'Twój profil ciała jest gotowy';

  @override
  String get ritualOnboardingBody =>
      'Od teraz każdy wpis pomoże Ci choć trochę lepiej zrozumieć siebie.';

  @override
  String get suggestEntry => 'Zaproponuj pomysł';

  @override
  String get suggestBody =>
      'Coś nie działa tak, jak powinno, albo brakuje Ci jakiejś funkcji? Zespół czyta każdą wiadomość.';

  @override
  String get suggestHint => 'Opisz swój pomysł lub problem, na który trafiłaś…';

  @override
  String get suggestSend => 'Wyślij';

  @override
  String get suggestThanks =>
      'Twoja sugestia dotarła do zespołu. Czytamy każdą z nich.';

  @override
  String get suggestFailed => 'Nie udało się wysłać. Spróbuj ponownie.';
}
