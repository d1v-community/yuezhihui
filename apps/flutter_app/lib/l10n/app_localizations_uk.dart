// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline => 'Вхід за кодом із листа, анкета й щоденні записи.';

  @override
  String get connecting => 'Підключення...';

  @override
  String get continueAction => 'Продовжити';

  @override
  String get login => 'Увійти';

  @override
  String get logout => 'Вийти';

  @override
  String get email => 'Ел. пошта';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'Надіслати код';

  @override
  String get verificationCode => 'Код підтвердження';

  @override
  String get verifyAndLogin => 'Підтвердити й увійти';

  @override
  String get resendCode => 'Надіслати знову';

  @override
  String get verifyEmail => 'Підтвердіть пошту';

  @override
  String get enterEmail => 'Введіть пошту';

  @override
  String get editEmail => 'Змінити';

  @override
  String get clearEmail => 'Очистити пошту';

  @override
  String get enterCode => 'Введіть код підтвердження';

  @override
  String get codePlaceholder => 'Введіть 6-значний код';

  @override
  String get pasteCode => 'Вставити код';

  @override
  String get resendAvailable => 'Можна надіслати код повторно';

  @override
  String resendCountdown(int seconds) {
    return 'Повторно через $seconds с';
  }

  @override
  String get devCode => 'Код підтвердження (режим розробки)';

  @override
  String get codeCopied => 'Код скопійовано';

  @override
  String get copyCode => 'Скопіювати код';

  @override
  String get fillAndLogin => 'Вставити й увійти';

  @override
  String get browseEncyclopedia => 'Відкрити енциклопедію';

  @override
  String get codeResent => 'Новий код підтвердження надіслано';

  @override
  String get clipboardCodeMissing => 'У буфері обміну немає 6-значного коду';

  @override
  String get emailCodeLogin => 'Вхід за кодом із листа';

  @override
  String get codeSentDescription =>
      '6-значний код підтвердження надіслано на вашу пошту.';

  @override
  String get verificationStep => 'Підтвердження';

  @override
  String get sendCodeFailed => 'Не вдалося надіслати код. Спробуйте ще раз.';

  @override
  String get invalidOrExpiredCode => 'Код недійсний або термін його дії минув.';

  @override
  String get loginFailed => 'Не вдалося увійти. Спробуйте ще раз.';

  @override
  String get unexpectedError => 'Щось пішло не так. Спробуйте ще раз.';

  @override
  String get codeSentHint => 'Код надіслано на цю пошту.';

  @override
  String get marketingHint => 'Ми не надсилаємо рекламних листів.';

  @override
  String get invalidEmail => 'Введіть коректну адресу пошти.';

  @override
  String get invalidCode => 'Введіть 6-значний код.';

  @override
  String get loadFailed => 'Не вдалося завантажити. Спробуйте ще раз.';

  @override
  String get homeTab => 'День';

  @override
  String get analysisTab => 'Аналіз';

  @override
  String get encyclopediaTab => 'Енциклопедія';

  @override
  String get settingsTab => 'Налаштування';

  @override
  String get homeTitle => 'Щоденні записи';

  @override
  String get homeSubtitle =>
      'Зберігає легкі картки й м\'який фон із застосунку Taro.';

  @override
  String get openOnboarding => 'Продовжити анкету';

  @override
  String get viewAnalysis => 'Переглянути аналіз';

  @override
  String get todaySummary => 'Сьогодні';

  @override
  String get signedInAs => 'Ви увійшли як';

  @override
  String get analysisTitle => 'Аналіз';

  @override
  String get analysisSubtitle =>
      'Записи об\'єднуються в цикли з підказками щодо трендів і ризиків.';

  @override
  String get startAnalysis => 'Почати аналіз';

  @override
  String get healthScore => 'Індекс здоров\'я';

  @override
  String get cycleCount => 'Кількість циклів';

  @override
  String get trend => 'Тренд';

  @override
  String get settingsTitle => 'Налаштування';

  @override
  String get settingsSubtitle =>
      'Обліковий запис, конфіденційність і параметри записів.';

  @override
  String get signedInAccount => 'Поточний обліковий запис';

  @override
  String get accountSection => 'Обліковий запис';

  @override
  String get privacyLanguageSection => 'Конфіденційність і мова';

  @override
  String get recordDisplaySection => 'Відображення записів';

  @override
  String get supportFeedbackSection => 'Підтримка й відгуки';

  @override
  String get nickname => 'Ім\'я';

  @override
  String get nicknameSaved => 'Ім\'я збережено';

  @override
  String get saving => 'Збереження...';

  @override
  String get saveNickname => 'Зберегти ім\'я';

  @override
  String get tamponHabit => 'Я користуюся тампонами';

  @override
  String get tamponHabitHint =>
      'Синхронізується з обліковим записом і визначає, чи показувати тампони на головній';

  @override
  String get showTamponRecords => 'Показувати тампони';

  @override
  String get hideTamponRecords => 'Приховати тампони';

  @override
  String researchConsent(Object status) {
    return 'Згода на дослідження: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'Статус згоди на дослідження: $status';
  }

  @override
  String get consentAgreed => 'Надано';

  @override
  String get consentDeclined => 'Не надано';

  @override
  String get consentNotSet => 'Не вказано';

  @override
  String get consentUnavailable => 'Недоступно';

  @override
  String get editResearchConsent => 'Змінити згоду на дослідження';

  @override
  String get savingPreferences => 'Збереження налаштувань...';

  @override
  String get preferencesSaveFailed =>
      'Не вдалося зберегти. Попередні налаштування відновлено.';

  @override
  String get displaySettingsSaved => 'Налаштування відображення збережено';

  @override
  String get inputModeSaved => 'Спосіб введення збережено';

  @override
  String get showPadModule => 'Показувати прокладки';

  @override
  String get showPadModuleHint =>
      'Впливає лише на головний екран, а не на збережені записи';

  @override
  String get showRealtimeBleeding => 'Показувати об\'єм крововтрати';

  @override
  String get showRealtimeBleedingHint =>
      'Приховує лише підсумок, не впливаючи на записи й аналіз';

  @override
  String get inputMode => 'Режим введення';

  @override
  String get inputModeHint =>
      'У точному режимі об\'єм задається повзунком. У швидкому — додається натисканням кнопок.';

  @override
  String get padPrecisionMode => 'Точний режим для прокладок';

  @override
  String get tamponPrecisionMode => 'Точний режим для тампонів';

  @override
  String get dragSliderInput => 'Перетягніть повзунок';

  @override
  String get quickButtonInput => 'Натисніть кнопку, щоб швидко додати';

  @override
  String get padPrecisionPreview =>
      'Попередній перегляд точного режиму для прокладок';

  @override
  String get tamponPrecisionPreview =>
      'Попередній перегляд точного режиму для тампонів';

  @override
  String get previewSpecifications => 'Переглянути розміри й об\'єми';

  @override
  String get previewTamponHeight => 'Переглянути моделі й рівень просочення';

  @override
  String get previewEnabledEffect => 'Переглянути, як це виглядатиме';

  @override
  String get padPreviewTitle =>
      'Прокладки · Попередній перегляд точного режиму';

  @override
  String get tamponPreviewTitle =>
      'Тампони · Попередній перегляд точного режиму';

  @override
  String get precisionEnabledCaption =>
      'Точне введення увімкнено. На головному екрані будуть ті самі розміри й повзунок.';

  @override
  String get tamponPrecisionEnabledCaption =>
      'Точне введення увімкнено. Рівень просочення змінюється разом з об\'ємом.';

  @override
  String get quickModeCaption =>
      'Зараз швидкий режим. Увімкніть точний, щоб вводити об\'єм повзунком на головному екрані.';

  @override
  String get padUnit => 'мл / прокладка';

  @override
  String get tamponUnit => 'мл / тампон';

  @override
  String get padLiner => 'Щоденна';

  @override
  String get padDay => 'Денна';

  @override
  String get padNight => 'Нічна';

  @override
  String get padPants => 'Менструальні трусики';

  @override
  String get tamponMini => 'Міні';

  @override
  String get tamponRegular => 'Нормал';

  @override
  String get tamponLarge => 'Супер';

  @override
  String get tamponSuper => 'Супер плюс';

  @override
  String get pad => 'Прокладка';

  @override
  String get tampon => 'Тампон';

  @override
  String bleedingVolume(Object volume) {
    return 'Об\'єм $volume';
  }

  @override
  String get volumeLow => 'Мало';

  @override
  String get volumeMedium => 'Середньо';

  @override
  String get volumeHigh => 'Багато';

  @override
  String get preview => 'Перегляд';

  @override
  String get done => 'Готово';

  @override
  String get submitFeedback => 'Надіслати відгук';

  @override
  String get deleteAccount => 'Видалити обліковий запис';

  @override
  String get deleteAccountDescription =>
      'Після видалення облікового запису ви одразу вийдете з системи. Повторна реєстрація з тією самою поштою створить новий обліковий запис — поточні дані не відновляться.';

  @override
  String get confirmCurrentEmail =>
      'Введіть поточну пошту, щоб підтвердити видалення:';

  @override
  String get confirmEmail => 'Підтвердіть пошту';

  @override
  String get deletingAccountState =>
      'Видаляємо обліковий запис і завершуємо поточний сеанс...';

  @override
  String get cancel => 'Скасувати';

  @override
  String get deleting => 'Видалення...';

  @override
  String get confirmDelete => 'Підтвердити видалення';

  @override
  String get confirmDeleteEmailError =>
      'Введіть пошту, з якою ви увійшли, щоб підтвердити видалення';

  @override
  String get accountDeleted =>
      'Обліковий запис видалено. Повторна реєстрація створить новий обліковий запис.';

  @override
  String get guestBanner =>
      'Гостьовий режим: енциклопедія доступна, а записи й аналіз — лише після входу.';

  @override
  String get goToLogin => 'Увійти';

  @override
  String get continueAfterLogin => 'Продовжити після входу';

  @override
  String get loginRequired => 'Увійдіть, щоб користуватися цією функцією.';

  @override
  String get loginBenefitDescription =>
      'Увійдіть, щоб зберігати щоденні записи, переглядати аналіз і синхронізувати дані між пристроями.';

  @override
  String get loginBenefitRecords => 'Ваші записи в безпеці';

  @override
  String get loginBenefitAnalysis => 'Автоматичний аналіз циклів';

  @override
  String get loginBenefitSync => 'Синхронізація між пристроями';

  @override
  String get browseFirst => 'Спершу роздивитися';

  @override
  String get language => 'Мова';

  @override
  String get languageSystem => 'Як у системі';

  @override
  String get languageZh => 'Китайська';

  @override
  String get languageEn => 'English';

  @override
  String get apiBaseUrl => 'Адреса API';

  @override
  String get copyTokenHint =>
      'Клієнт Flutter використовує Bearer-токен і не залежить від cookie.';

  @override
  String get loggedOut => 'Ви вийшли з облікового запису';

  @override
  String get onboardingTitle => 'Анкета';

  @override
  String get onboardingSubtitle =>
      'У репозиторії вже є повний API анкети. У Flutter поки сторінка-заглушка, далі її буде доопрацьовано за зразком Taro.';

  @override
  String get goToHome => 'На головну';

  @override
  String get unknown => 'Не вказано';

  @override
  String get authenticated => 'Вхід виконано';

  @override
  String get notAuthenticated => 'Вхід не виконано';

  @override
  String get useTampon => 'Увімкнути модуль тампонів';

  @override
  String get refresh => 'Оновити';

  @override
  String get loading => 'Завантаження...';

  @override
  String get retry => 'Повторити';

  @override
  String get guestGateTitle => 'Потрібно увійти';

  @override
  String get guestGateDescription =>
      'Енциклопедія відкрита для всіх. Записи, аналіз і налаштування доступні після входу.';

  @override
  String get backToEncyclopedia => 'Назад до енциклопедії';

  @override
  String get feedbackTitle => 'Відгук';

  @override
  String get feedbackType => 'Тип звернення';

  @override
  String get feedbackBug => 'Помилка';

  @override
  String get feedbackExperience => 'Зручність';

  @override
  String get feedbackFeature => 'Пропозиція';

  @override
  String get feedbackContent => 'Вміст';

  @override
  String get feedbackOther => 'Інше';

  @override
  String get feedbackSubmitted => 'Надіслано';

  @override
  String get feedbackDraftRestored => 'Чернетку відновлено';

  @override
  String get feedbackDraftHint => 'Чернетка зберігається автоматично';

  @override
  String feedbackDraftSaved(Object time) {
    return 'Чернетку збережено $time';
  }

  @override
  String get feedbackDescription => 'Опис';

  @override
  String get feedbackDescriptionHint =>
      'Опишіть, що ви робили, чого очікували і що сталося';

  @override
  String get feedbackSpecificHint => 'Подробиці допоможуть нам розібратися';

  @override
  String get feedbackMinimumHint => 'Щонайменше 5 символів';

  @override
  String get feedbackContact => 'Контакт (необов\'язково)';

  @override
  String get feedbackContactHint => 'Пошта / месенджер / телефон';

  @override
  String get submitting => 'Надсилання...';

  @override
  String get cycleDetail => 'Подробиці циклу';

  @override
  String get cycleShareCopied => 'Посилання на цикл скопійовано';

  @override
  String get cycleSummaryCopied => 'Зведення циклу скопійовано';

  @override
  String get copyCycleSummary => 'Скопіювати зведення циклу';

  @override
  String get explanationLinkCopied => 'Посилання на пояснення скопійовано';

  @override
  String get dailyDetails => 'По днях';

  @override
  String get noBleedingDays => 'У цьому циклі немає записаних днів кровотечі.';

  @override
  String get productSettlement => 'Підсумок за засобами';

  @override
  String get cycleLoadFailed => 'Не вдалося завантажити подробиці циклу';

  @override
  String daysAndVolume(Object days, Object volume) {
    return 'Днів: $days · $volume мл';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'Колір: $color · згустки: $clot · симптоми: $symptoms';
  }

  @override
  String get notRecorded => 'Немає запису';

  @override
  String get level => 'Рівень';

  @override
  String get distribution => 'Розподіл';

  @override
  String get color => 'Колір';

  @override
  String get clot => 'Згустки';

  @override
  String get distributionAbnormal => 'Відхилення в розподілі';

  @override
  String get colorAbnormal => 'Відхилення в кольорі';

  @override
  String get clotAbnormal => 'Відхилення щодо згустків';

  @override
  String get trendStable => 'Загальний тренд стабільний';

  @override
  String summaryHighlights(Object highlights) {
    return 'Головне: $highlights';
  }

  @override
  String get encyclopediaTitle => 'Енциклопедія';

  @override
  String get encyclopediaSubtitle => 'Розберіться в об\'ємі, ризиках і змінах.';

  @override
  String get encyclopediaNote => 'НОТАТКИ ПРО ЗДОРОВ\'Я';

  @override
  String get encyclopediaHeroTitle => 'Об\'єм менструації — зрозуміло';

  @override
  String get encyclopediaHeroBody =>
      'Об\'єм виділень можна зрозуміти й оцінити. Це справжній показник здоров\'я.';

  @override
  String get copiedLink => 'Посилання скопійовано';

  @override
  String get collapse => 'Згорнути';

  @override
  String get expand => 'Розгорнути';

  @override
  String get keyPoints => 'Головне';

  @override
  String get redFlags => 'Тривожні ознаки';

  @override
  String get kbVitalTag => 'Спостереження';

  @override
  String get kbVitalTitle => 'Менструація — показник життєво важливих функцій';

  @override
  String get kbVitalLead =>
      'Терміни циклу, об\'єм, колір, біль і характер кровотечі — усе це сигнали організму.';

  @override
  String get kbVitalBody1 =>
      'Сприймайте кожну менструацію як щомісячний знімок здоров\'я — так простіше вчасно помітити рясні кровотечі, ризик анемії чи стійкий біль.';

  @override
  String get kbVitalBody2 =>
      'Регулярні записи перетворюють розмиті відчуття на порівнювані дані, які можна обговорити з лікарем.';

  @override
  String get kbVitalBullet1 =>
      'Відстежуйте зміни, щоб бачити їх чітко і спокійно';

  @override
  String get kbVitalBullet2 =>
      'Закономірності важливіші за один незвичний день';

  @override
  String get kbVitalBullet3 => 'Чіткий опис допомагає ухвалювати рішення';

  @override
  String get kbNormalTag => 'Основи';

  @override
  String get kbNormalTitle => 'Знайте норму, щоб помічати зміни';

  @override
  String get kbNormalLead =>
      'Про менструацію свідчить не лише те, чи вона настала.';

  @override
  String get kbNormalBody =>
      'Оцінюйте разом терміни, тривалість, об\'єм, згустки, колір і біль. Раптові зміни варті уваги.';

  @override
  String get kbNormalBullet1 =>
      'Цикл 21–35 днів трапляється часто; важлива ваша власна закономірність';

  @override
  String get kbNormalBullet2 =>
      'Менструація зазвичай триває 3–7 днів; кровотеча понад 8 днів вважається тривалою й потребує уваги';

  @override
  String get kbNormalBullet3 =>
      '20–80 мл за цикл — поширена норма; значно більше може вказувати на ризик';

  @override
  String get kbNormalBullet4 =>
      'Часті великі згустки, слабкість, запаморочення чи нічні протікання варто записувати';

  @override
  String get kbRiskTag => 'Ризик';

  @override
  String get kbRiskTitle => 'Рясну кровотечу легко недооцінити';

  @override
  String get kbRiskLead =>
      'Рясні виділення — не ознака міцного здоров\'я, і їх не варто ігнорувати.';

  @override
  String get kbRiskBody =>
      'Зверніть увагу, якщо засоби доводиться міняти дуже часто, страждають сон чи робота, з\'являються слабкість і запаморочення.';

  @override
  String get kbRiskFlag1 =>
      'Прокладка чи тампон промокає щогодини протягом кількох годин';

  @override
  String get kbRiskFlag2 =>
      'Доводиться міняти засоби вночі або використовувати кілька одночасно';

  @override
  String get kbRiskFlag3 => 'Кровотеча понад 7 днів, що заважає звичному життю';

  @override
  String get kbRiskFlag4 =>
      'Слабкість, запаморочення, прискорене серцебиття чи задишка';

  @override
  String get kbTrackTag => 'Чек-лист';

  @override
  String get kbTrackTitle => 'Відстежуйте 6 корисних параметрів';

  @override
  String get kbTrackLead =>
      'Невеликого, але регулярного набору записів достатньо.';

  @override
  String get kbTrackBody =>
      'Ці параметри дають змогу аналізувати тренди й попереджати про ризики.';

  @override
  String get kbTrackBullet1 => 'Дата початку, дата завершення й тривалість';

  @override
  String get kbTrackBullet2 => 'Об\'єм за день або частота заміни засобів';

  @override
  String get kbTrackBullet3 => 'Колір і згустки';

  @override
  String get kbTrackBullet4 => 'Сила болю й прийом ліків';

  @override
  String get kbTrackBullet5 => 'Кровотечі поза менструацією';

  @override
  String get kbTrackBullet6 => 'Зміни енергії та сну';

  @override
  String get homeSubtitleActive =>
      'Записуйте щодня. Чернетки зберігаються автоматично.';

  @override
  String get firstDayGuide =>
      'Відкрито дату початку останньої менструації. Почніть із запису цього дня.';

  @override
  String get earliestDateReached => 'Це найраніша дата';

  @override
  String get todayReached => 'Уже сьогодні';

  @override
  String deletedEvent(Object target) {
    return 'Видалено: $target';
  }

  @override
  String get undo => 'Скасувати';

  @override
  String get editEvent => 'Змінити запис';

  @override
  String get padType => 'Тип прокладки';

  @override
  String get tamponModel => 'Тип тампона';

  @override
  String get clotType => 'Тип згустка';

  @override
  String get smallClot => 'Дрібний згусток';

  @override
  String get largeClot => 'Великий згусток';

  @override
  String get delete => 'Видалити';

  @override
  String get saveChanges => 'Зберегти зміни';

  @override
  String get recordSaved => 'Запис збережено';

  @override
  String get recordSaveFailedDraftKept =>
      'Не вдалося надіслати. Зміни збережено в локальній чернетці.';

  @override
  String get recentDays => 'Останні 14 днів';

  @override
  String get dateStripHint =>
      'Торкніться дати, щоб перемкнутися. Крапки — колір, числа — об\'єм.';

  @override
  String get previousDay => 'Попередній день';

  @override
  String get nextDay => 'Наступний день';

  @override
  String get today => 'Сьогодні';

  @override
  String get switching => 'Перемикання';

  @override
  String get todayLimit => 'Це сьогодні';

  @override
  String get markColorAndClots => 'Позначити колір і згустки';

  @override
  String get colorAndSymptoms => 'Колір і симптоми';

  @override
  String get addSmallClot => '+ Дрібний згусток';

  @override
  String get addLargeClot => '+ Великий згусток';

  @override
  String get recordedItems => 'Записано';

  @override
  String get todayRecords => 'Записи за сьогодні';

  @override
  String get noRecordsToday => 'Сьогодні записів поки немає.';

  @override
  String get saveRecord => 'Зберегти запис';

  @override
  String get synced => 'Синхронізовано';

  @override
  String symptomEvent(Object name) {
    return 'Симптом · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'Прокладка · $type · $volume мл';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'Тампон · $model · $volume мл';
  }

  @override
  String quotedEvent(Object name) {
    return '«$name»';
  }

  @override
  String get symptom => 'Симптом';

  @override
  String get padRecord => 'Запис про прокладку';

  @override
  String get tamponRecord => 'Запис про тампон';

  @override
  String get colorPink => 'Рожевий';

  @override
  String get colorRed => 'Червоний';

  @override
  String get colorRust => 'Іржавий';

  @override
  String get colorDark => 'Темно-червоний';

  @override
  String get colorBrown => 'Коричневий';

  @override
  String get draftPending => 'Чернетку не надіслано';

  @override
  String todayTotal(Object volume) {
    return 'Разом за сьогодні: $volume мл';
  }

  @override
  String get realtimeVolumeHidden => 'Об\'єм приховано';

  @override
  String get clotEstimate => 'Оцінка згустків';

  @override
  String get syncing => 'Синхронізація';

  @override
  String draftSavedAt(Object time) {
    return 'Чернетку збережено $time';
  }

  @override
  String syncedAt(Object time) {
    return 'Синхронізовано $time';
  }

  @override
  String get cloudRecord => 'Запис у хмарі';

  @override
  String get quickInput => 'Швидке введення';

  @override
  String get additionalInput => 'Додати ще';

  @override
  String get precisionInputHint =>
      'Перетягніть, щоб вибрати точне значення в мл.';

  @override
  String get quickInputHint =>
      'Торкніться готового значення, щоб швидко додати.';

  @override
  String addVolume(Object volume) {
    return 'Додати $volume мл';
  }

  @override
  String get tapToAdd => 'Торкніться, щоб додати';

  @override
  String get reviewBeforeSubmit => 'Перевірте перед надсиланням';

  @override
  String get submitAndStart => 'Надіслати й почати записи';

  @override
  String completedProgress(Object current, Object total) {
    return 'Виконано $current/$total';
  }

  @override
  String get previousQuestion => 'Назад';

  @override
  String get skip => 'Пропустити';

  @override
  String get nextQuestion => 'Далі';

  @override
  String get submittingShort => 'Надсилання';

  @override
  String get searchAndSelect => 'Знайти й вибрати';

  @override
  String get uncertain => 'Не впевнена';

  @override
  String get uncertainOrForgot => 'Не впевнена / не пам\'ятаю';

  @override
  String get preferNotToSay => 'Волію не відповідати';

  @override
  String get selectDate => 'Вибрати дату';

  @override
  String get exactDate => 'Точна дата';

  @override
  String get yearMonthOnly => 'Лише рік і місяць';

  @override
  String get year => 'Рік';

  @override
  String get month => 'Місяць';

  @override
  String get analysisSubtitleActive => 'Ризики та зміни циклу.';

  @override
  String loadFailedWithError(Object error) {
    return 'Не вдалося завантажити: $error';
  }

  @override
  String get priorityRisks => 'Основні ризики';

  @override
  String get allCycles => 'Усі цикли';

  @override
  String get cycles => 'Цикли';

  @override
  String get noCycles => 'Поки немає циклів для аналізу.';

  @override
  String get moreCycles => 'Ще цикли';

  @override
  String get riskLinkCopied => 'Посилання на джерело скопійовано';

  @override
  String get sharing => 'Надсилання...';

  @override
  String get share => 'Поділитися';

  @override
  String get scoreUnit => 'бал.';

  @override
  String get regularity => 'Регулярність';

  @override
  String get recentCycle => 'Останній цикл';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · днів: $days · $volume мл$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · інтервал, днів: $days';
  }

  @override
  String get sourceAcogVital =>
      'ACOG: менструальний цикл як показник життєво важливих функцій';

  @override
  String get sourceMayoCycle => 'Mayo Clinic: основи менструального циклу';

  @override
  String get sourceCdcHeavy => 'CDC: рясні менструальні кровотечі';

  @override
  String get sourceNhsHeavy => 'NHS: рясні менструації';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic: рясні менструальні кровотечі';

  @override
  String get sourceWhoEndometriosis => 'ВООЗ: ендометріоз';

  @override
  String get ritualRecordSavedTitle => 'Записано';

  @override
  String get ritualRecordSavedBody =>
      'Сьогоднішні дані про ваше тіло надійно збережено.';

  @override
  String get ritualFirstRecordTitle => 'Ваш перший запис';

  @override
  String get ritualFirstRecordBody =>
      'Тут починається історія вашого тіла. Продовжуйте — і закономірності проявляться.';

  @override
  String get ritualOnboardingTitle => 'Ваш профіль готовий';

  @override
  String get ritualOnboardingBody =>
      'Відтепер кожен запис допомагає краще розуміти себе.';

  @override
  String get suggestEntry => 'Запропонувати ідею';

  @override
  String get suggestBody =>
      'Щось незручно або бракує якоїсь функції? Команда читає кожне повідомлення.';

  @override
  String get suggestHint =>
      'Опишіть свою ідею або проблему, з якою зіткнулися…';

  @override
  String get suggestSend => 'Надіслати';

  @override
  String get suggestThanks => 'Вашу пропозицію отримано. Ми читаємо кожну.';

  @override
  String get suggestFailed => 'Не вдалося надіслати. Спробуйте ще раз.';
}
