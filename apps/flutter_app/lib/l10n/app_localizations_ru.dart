// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline =>
      'Вход по коду из письма, анкета и ежедневные записи.';

  @override
  String get connecting => 'Подключение...';

  @override
  String get continueAction => 'Продолжить';

  @override
  String get login => 'Войти';

  @override
  String get logout => 'Выйти';

  @override
  String get email => 'Эл. почта';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'Отправить код';

  @override
  String get verificationCode => 'Код подтверждения';

  @override
  String get verifyAndLogin => 'Подтвердить и войти';

  @override
  String get resendCode => 'Отправить снова';

  @override
  String get verifyEmail => 'Подтвердите почту';

  @override
  String get enterEmail => 'Введите почту';

  @override
  String get editEmail => 'Изменить';

  @override
  String get clearEmail => 'Очистить почту';

  @override
  String get enterCode => 'Введите код подтверждения';

  @override
  String get codePlaceholder => 'Введите 6-значный код';

  @override
  String get pasteCode => 'Вставить код';

  @override
  String get resendAvailable => 'Можно отправить код повторно';

  @override
  String resendCountdown(int seconds) {
    return 'Повторно через $seconds с';
  }

  @override
  String get devCode => 'Код подтверждения (режим разработки)';

  @override
  String get codeCopied => 'Код скопирован';

  @override
  String get copyCode => 'Скопировать код';

  @override
  String get fillAndLogin => 'Вставить и войти';

  @override
  String get browseEncyclopedia => 'Открыть энциклопедию';

  @override
  String get codeResent => 'Новый код подтверждения отправлен';

  @override
  String get clipboardCodeMissing => 'В буфере обмена нет 6-значного кода';

  @override
  String get emailCodeLogin => 'Вход по коду из письма';

  @override
  String get codeSentDescription =>
      '6-значный код подтверждения отправлен на вашу почту.';

  @override
  String get verificationStep => 'Подтверждение';

  @override
  String get sendCodeFailed => 'Не удалось отправить код. Попробуйте ещё раз.';

  @override
  String get invalidOrExpiredCode =>
      'Код недействителен или срок его действия истёк.';

  @override
  String get loginFailed => 'Не удалось войти. Попробуйте ещё раз.';

  @override
  String get unexpectedError => 'Что-то пошло не так. Попробуйте ещё раз.';

  @override
  String get codeSentHint => 'Код отправлен на эту почту.';

  @override
  String get marketingHint => 'Мы не присылаем рекламные письма.';

  @override
  String get invalidEmail => 'Введите корректный адрес почты.';

  @override
  String get invalidCode => 'Введите 6-значный код.';

  @override
  String get loadFailed => 'Не удалось загрузить. Попробуйте ещё раз.';

  @override
  String get homeTab => 'День';

  @override
  String get analysisTab => 'Анализ';

  @override
  String get encyclopediaTab => 'Энциклопедия';

  @override
  String get settingsTab => 'Настройки';

  @override
  String get homeTitle => 'Ежедневные записи';

  @override
  String get homeSubtitle =>
      'Сохраняет лёгкие карточки и мягкий фон из приложения Taro.';

  @override
  String get openOnboarding => 'Продолжить анкету';

  @override
  String get viewAnalysis => 'Смотреть анализ';

  @override
  String get todaySummary => 'Сегодня';

  @override
  String get signedInAs => 'Вы вошли как';

  @override
  String get analysisTitle => 'Анализ';

  @override
  String get analysisSubtitle =>
      'Записи объединяются в циклы с подсказками о трендах и рисках.';

  @override
  String get startAnalysis => 'Начать анализ';

  @override
  String get healthScore => 'Индекс здоровья';

  @override
  String get cycleCount => 'Число циклов';

  @override
  String get trend => 'Тренд';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsSubtitle =>
      'Аккаунт, конфиденциальность и параметры записей.';

  @override
  String get signedInAccount => 'Текущий аккаунт';

  @override
  String get accountSection => 'Аккаунт';

  @override
  String get privacyLanguageSection => 'Конфиденциальность и язык';

  @override
  String get recordDisplaySection => 'Отображение записей';

  @override
  String get supportFeedbackSection => 'Поддержка и отзывы';

  @override
  String get nickname => 'Имя';

  @override
  String get nicknameSaved => 'Имя сохранено';

  @override
  String get saving => 'Сохранение...';

  @override
  String get saveNickname => 'Сохранить имя';

  @override
  String get tamponHabit => 'Я пользуюсь тампонами';

  @override
  String get tamponHabitHint =>
      'Синхронизируется с аккаунтом и определяет, показывать ли тампоны на главной';

  @override
  String get showTamponRecords => 'Показывать тампоны';

  @override
  String get hideTamponRecords => 'Скрыть тампоны';

  @override
  String researchConsent(Object status) {
    return 'Согласие на исследования: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'Статус согласия на исследования: $status';
  }

  @override
  String get consentAgreed => 'Дано';

  @override
  String get consentDeclined => 'Не дано';

  @override
  String get consentNotSet => 'Не указано';

  @override
  String get consentUnavailable => 'Недоступно';

  @override
  String get editResearchConsent => 'Изменить согласие на исследования';

  @override
  String get savingPreferences => 'Сохранение настроек...';

  @override
  String get preferencesSaveFailed =>
      'Не удалось сохранить. Прежние настройки восстановлены.';

  @override
  String get displaySettingsSaved => 'Настройки отображения сохранены';

  @override
  String get inputModeSaved => 'Способ ввода сохранён';

  @override
  String get showPadModule => 'Показывать прокладки';

  @override
  String get showPadModuleHint =>
      'Влияет только на главный экран, а не на сохранённые записи';

  @override
  String get showRealtimeBleeding => 'Показывать объём кровопотери';

  @override
  String get showRealtimeBleedingHint =>
      'Скрывает только итог, не влияя на записи и анализ';

  @override
  String get inputMode => 'Режим ввода';

  @override
  String get inputModeHint =>
      'В точном режиме объём задаётся ползунком. В быстром — добавляется нажатием кнопок.';

  @override
  String get padPrecisionMode => 'Точный режим для прокладок';

  @override
  String get tamponPrecisionMode => 'Точный режим для тампонов';

  @override
  String get dragSliderInput => 'Перетащите ползунок';

  @override
  String get quickButtonInput => 'Нажмите кнопку, чтобы быстро добавить';

  @override
  String get padPrecisionPreview => 'Предпросмотр точного режима для прокладок';

  @override
  String get tamponPrecisionPreview =>
      'Предпросмотр точного режима для тампонов';

  @override
  String get previewSpecifications => 'Посмотреть размеры и объёмы';

  @override
  String get previewTamponHeight => 'Посмотреть модели и уровень пропитки';

  @override
  String get previewEnabledEffect => 'Посмотреть, как это будет выглядеть';

  @override
  String get padPreviewTitle => 'Прокладки · Предпросмотр точного режима';

  @override
  String get tamponPreviewTitle => 'Тампоны · Предпросмотр точного режима';

  @override
  String get precisionEnabledCaption =>
      'Точный ввод включён. На главном экране будут те же размеры и ползунок.';

  @override
  String get tamponPrecisionEnabledCaption =>
      'Точный ввод включён. Уровень пропитки меняется вместе с объёмом.';

  @override
  String get quickModeCaption =>
      'Сейчас быстрый режим. Включите точный, чтобы вводить объём ползунком на главном экране.';

  @override
  String get padUnit => 'мл / прокладка';

  @override
  String get tamponUnit => 'мл / тампон';

  @override
  String get padLiner => 'Ежедневная';

  @override
  String get padDay => 'Дневная';

  @override
  String get padNight => 'Ночная';

  @override
  String get padPants => 'Менструальные трусы';

  @override
  String get tamponMini => 'Мини';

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
    return 'Объём $volume';
  }

  @override
  String get volumeLow => 'Мало';

  @override
  String get volumeMedium => 'Средне';

  @override
  String get volumeHigh => 'Много';

  @override
  String get preview => 'Предпросмотр';

  @override
  String get done => 'Готово';

  @override
  String get submitFeedback => 'Отправить отзыв';

  @override
  String get deleteAccount => 'Удалить аккаунт';

  @override
  String get deleteAccountDescription =>
      'После удаления аккаунта вы сразу выйдете из системы. Повторная регистрация с той же почтой создаст новый аккаунт — текущие данные не восстановятся.';

  @override
  String get confirmCurrentEmail =>
      'Введите текущую почту для подтверждения удаления:';

  @override
  String get confirmEmail => 'Подтвердите почту';

  @override
  String get deletingAccountState =>
      'Удаляем аккаунт и завершаем текущий сеанс...';

  @override
  String get cancel => 'Отмена';

  @override
  String get deleting => 'Удаление...';

  @override
  String get confirmDelete => 'Подтвердить удаление';

  @override
  String get confirmDeleteEmailError =>
      'Введите почту, с которой вы вошли, чтобы подтвердить удаление';

  @override
  String get accountDeleted =>
      'Аккаунт удалён. Повторная регистрация создаст новый аккаунт.';

  @override
  String get guestBanner =>
      'Гостевой режим: энциклопедия доступна, а записи и анализ — только после входа.';

  @override
  String get goToLogin => 'Войти';

  @override
  String get continueAfterLogin => 'Продолжить после входа';

  @override
  String get loginRequired => 'Войдите, чтобы пользоваться этой функцией.';

  @override
  String get loginBenefitDescription =>
      'Войдите, чтобы сохранять ежедневные записи, смотреть анализ и синхронизировать данные между устройствами.';

  @override
  String get loginBenefitRecords => 'Ваши записи в сохранности';

  @override
  String get loginBenefitAnalysis => 'Автоматический анализ циклов';

  @override
  String get loginBenefitSync => 'Синхронизация между устройствами';

  @override
  String get browseFirst => 'Сначала осмотреться';

  @override
  String get language => 'Язык';

  @override
  String get languageSystem => 'Как в системе';

  @override
  String get languageZh => 'Китайский';

  @override
  String get languageEn => 'English';

  @override
  String get apiBaseUrl => 'Адрес API';

  @override
  String get copyTokenHint =>
      'Клиент Flutter использует Bearer-токен и не зависит от cookie.';

  @override
  String get loggedOut => 'Вы вышли из аккаунта';

  @override
  String get onboardingTitle => 'Анкета';

  @override
  String get onboardingSubtitle =>
      'В репозитории уже есть полный API анкеты. В Flutter пока страница-заглушка, далее она будет доработана по образцу Taro.';

  @override
  String get goToHome => 'На главную';

  @override
  String get unknown => 'Не указано';

  @override
  String get authenticated => 'Вход выполнен';

  @override
  String get notAuthenticated => 'Вход не выполнен';

  @override
  String get useTampon => 'Включить модуль тампонов';

  @override
  String get refresh => 'Обновить';

  @override
  String get loading => 'Загрузка...';

  @override
  String get retry => 'Повторить';

  @override
  String get guestGateTitle => 'Требуется вход';

  @override
  String get guestGateDescription =>
      'Энциклопедия открыта для всех. Записи, анализ и настройки доступны после входа.';

  @override
  String get backToEncyclopedia => 'Назад в энциклопедию';

  @override
  String get feedbackTitle => 'Отзыв';

  @override
  String get feedbackType => 'Тип обращения';

  @override
  String get feedbackBug => 'Ошибка';

  @override
  String get feedbackExperience => 'Удобство';

  @override
  String get feedbackFeature => 'Предложение';

  @override
  String get feedbackContent => 'Содержание';

  @override
  String get feedbackOther => 'Другое';

  @override
  String get feedbackSubmitted => 'Отправлено';

  @override
  String get feedbackDraftRestored => 'Черновик восстановлен';

  @override
  String get feedbackDraftHint => 'Черновик сохраняется автоматически';

  @override
  String feedbackDraftSaved(Object time) {
    return 'Черновик сохранён $time';
  }

  @override
  String get feedbackDescription => 'Описание';

  @override
  String get feedbackDescriptionHint =>
      'Опишите, что вы делали, что ожидали и что произошло';

  @override
  String get feedbackSpecificHint => 'Подробности помогут нам разобраться';

  @override
  String get feedbackMinimumHint => 'Минимум 5 символов';

  @override
  String get feedbackContact => 'Контакт (необязательно)';

  @override
  String get feedbackContactHint => 'Почта / мессенджер / телефон';

  @override
  String get submitting => 'Отправка...';

  @override
  String get cycleDetail => 'Подробности цикла';

  @override
  String get cycleShareCopied => 'Ссылка на цикл скопирована';

  @override
  String get cycleSummaryCopied => 'Сводка цикла скопирована';

  @override
  String get copyCycleSummary => 'Скопировать сводку цикла';

  @override
  String get explanationLinkCopied => 'Ссылка на пояснение скопирована';

  @override
  String get dailyDetails => 'По дням';

  @override
  String get noBleedingDays => 'В этом цикле нет записанных дней кровотечения.';

  @override
  String get productSettlement => 'Итог по средствам';

  @override
  String get cycleLoadFailed => 'Не удалось загрузить подробности цикла';

  @override
  String daysAndVolume(Object days, Object volume) {
    return 'Дней: $days · $volume мл';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'Цвет: $color · сгустки: $clot · симптомы: $symptoms';
  }

  @override
  String get notRecorded => 'Нет записи';

  @override
  String get level => 'Уровень';

  @override
  String get distribution => 'Распределение';

  @override
  String get color => 'Цвет';

  @override
  String get clot => 'Сгустки';

  @override
  String get distributionAbnormal => 'Отклонение в распределении';

  @override
  String get colorAbnormal => 'Отклонение в цвете';

  @override
  String get clotAbnormal => 'Отклонение по сгусткам';

  @override
  String get trendStable => 'Общий тренд стабилен';

  @override
  String summaryHighlights(Object highlights) {
    return 'Главное: $highlights';
  }

  @override
  String get encyclopediaTitle => 'Энциклопедия';

  @override
  String get encyclopediaSubtitle =>
      'Разберитесь в объёме, рисках и изменениях.';

  @override
  String get encyclopediaNote => 'ЗАМЕТКИ О ЗДОРОВЬЕ';

  @override
  String get encyclopediaHeroTitle => 'Объём менструации — понятно';

  @override
  String get encyclopediaHeroBody =>
      'Объём выделений можно понять и оценить. Это настоящий показатель здоровья.';

  @override
  String get copiedLink => 'Ссылка скопирована';

  @override
  String get collapse => 'Свернуть';

  @override
  String get expand => 'Развернуть';

  @override
  String get keyPoints => 'Главное';

  @override
  String get redFlags => 'Тревожные признаки';

  @override
  String get kbVitalTag => 'Наблюдение';

  @override
  String get kbVitalTitle => 'Менструация — показатель жизненно важных функций';

  @override
  String get kbVitalLead =>
      'Сроки цикла, объём, цвет, боль и характер кровотечения — всё это сигналы организма.';

  @override
  String get kbVitalBody1 =>
      'Воспринимайте каждую менструацию как ежемесячный снимок здоровья — так проще вовремя заметить обильные кровотечения, риск анемии или стойкую боль.';

  @override
  String get kbVitalBody2 =>
      'Регулярные записи превращают смутные ощущения в сравнимые данные, которые можно обсудить с врачом.';

  @override
  String get kbVitalBullet1 =>
      'Отслеживайте изменения, чтобы видеть их ясно и спокойно';

  @override
  String get kbVitalBullet2 => 'Закономерности важнее одного необычного дня';

  @override
  String get kbVitalBullet3 => 'Чёткое описание помогает принимать решения';

  @override
  String get kbNormalTag => 'Основы';

  @override
  String get kbNormalTitle => 'Знайте норму, чтобы замечать изменения';

  @override
  String get kbNormalLead =>
      'О менструации говорит не только то, пришла ли она.';

  @override
  String get kbNormalBody =>
      'Оценивайте вместе сроки, длительность, объём, сгустки, цвет и боль. Внезапные изменения заслуживают внимания.';

  @override
  String get kbNormalBullet1 =>
      'Цикл 21–35 дней встречается часто; важна ваша собственная закономерность';

  @override
  String get kbNormalBullet2 =>
      'Менструация обычно длится 3–7 дней; кровотечение дольше 8 дней считается затяжным и требует внимания';

  @override
  String get kbNormalBullet3 =>
      '20–80 мл за цикл — частая норма; значительно больше может указывать на риск';

  @override
  String get kbNormalBullet4 =>
      'Частые крупные сгустки, слабость, головокружение или ночные протечки стоит записывать';

  @override
  String get kbRiskTag => 'Риск';

  @override
  String get kbRiskTitle => 'Обильное кровотечение легко недооценить';

  @override
  String get kbRiskLead =>
      'Обильные выделения — не признак крепкого здоровья, и их не стоит игнорировать.';

  @override
  String get kbRiskBody =>
      'Обратите внимание, если средства приходится менять очень часто, страдают сон или работа, появляются слабость и головокружение.';

  @override
  String get kbRiskFlag1 =>
      'Прокладка или тампон промокает каждый час на протяжении нескольких часов';

  @override
  String get kbRiskFlag2 =>
      'Приходится менять средства ночью или использовать несколько одновременно';

  @override
  String get kbRiskFlag3 =>
      'Кровотечение дольше 7 дней, мешающее обычной жизни';

  @override
  String get kbRiskFlag4 =>
      'Слабость, головокружение, учащённое сердцебиение или одышка';

  @override
  String get kbTrackTag => 'Чек-лист';

  @override
  String get kbTrackTitle => 'Отслеживайте 6 полезных параметров';

  @override
  String get kbTrackLead =>
      'Небольшого, но регулярного набора записей достаточно.';

  @override
  String get kbTrackBody =>
      'Эти параметры позволяют анализировать тренды и предупреждать о рисках.';

  @override
  String get kbTrackBullet1 => 'Дата начала, дата окончания и длительность';

  @override
  String get kbTrackBullet2 => 'Объём за день или частота смены средств';

  @override
  String get kbTrackBullet3 => 'Цвет и сгустки';

  @override
  String get kbTrackBullet4 => 'Сила боли и приём лекарств';

  @override
  String get kbTrackBullet5 => 'Кровотечения вне менструации';

  @override
  String get kbTrackBullet6 => 'Изменения энергии и сна';

  @override
  String get homeSubtitleActive =>
      'Записывайте по дням. Черновики сохраняются автоматически.';

  @override
  String get firstDayGuide =>
      'Открыта дата начала последней менструации. Начните с записи этого дня.';

  @override
  String get earliestDateReached => 'Это самая ранняя дата';

  @override
  String get todayReached => 'Уже сегодня';

  @override
  String deletedEvent(Object target) {
    return 'Удалено: $target';
  }

  @override
  String get undo => 'Отменить';

  @override
  String get editEvent => 'Изменить запись';

  @override
  String get padType => 'Тип прокладки';

  @override
  String get tamponModel => 'Тип тампона';

  @override
  String get clotType => 'Тип сгустка';

  @override
  String get smallClot => 'Мелкий сгусток';

  @override
  String get largeClot => 'Крупный сгусток';

  @override
  String get delete => 'Удалить';

  @override
  String get saveChanges => 'Сохранить изменения';

  @override
  String get recordSaved => 'Запись сохранена';

  @override
  String get recordSaveFailedDraftKept =>
      'Не удалось отправить. Изменения сохранены в локальном черновике.';

  @override
  String get recentDays => 'Последние 14 дней';

  @override
  String get dateStripHint =>
      'Нажмите на дату, чтобы переключиться. Точки — цвет, числа — объём.';

  @override
  String get previousDay => 'Предыдущий день';

  @override
  String get nextDay => 'Следующий день';

  @override
  String get today => 'Сегодня';

  @override
  String get switching => 'Переключение';

  @override
  String get todayLimit => 'Это сегодня';

  @override
  String get markColorAndClots => 'Отметить цвет и сгустки';

  @override
  String get colorAndSymptoms => 'Цвет и симптомы';

  @override
  String get addSmallClot => '+ Мелкий сгусток';

  @override
  String get addLargeClot => '+ Крупный сгусток';

  @override
  String get recordedItems => 'Записано';

  @override
  String get todayRecords => 'Записи за сегодня';

  @override
  String get noRecordsToday => 'Сегодня записей пока нет.';

  @override
  String get saveRecord => 'Сохранить запись';

  @override
  String get synced => 'Синхронизировано';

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
  String get padRecord => 'Запись о прокладке';

  @override
  String get tamponRecord => 'Запись о тампоне';

  @override
  String get colorPink => 'Розовый';

  @override
  String get colorRed => 'Красный';

  @override
  String get colorRust => 'Ржавый';

  @override
  String get colorDark => 'Тёмно-красный';

  @override
  String get colorBrown => 'Коричневый';

  @override
  String get draftPending => 'Черновик не отправлен';

  @override
  String todayTotal(Object volume) {
    return 'Итого за сегодня: $volume мл';
  }

  @override
  String get realtimeVolumeHidden => 'Объём скрыт';

  @override
  String get clotEstimate => 'Оценка сгустков';

  @override
  String get syncing => 'Синхронизация';

  @override
  String draftSavedAt(Object time) {
    return 'Черновик сохранён $time';
  }

  @override
  String syncedAt(Object time) {
    return 'Синхронизировано $time';
  }

  @override
  String get cloudRecord => 'Запись в облаке';

  @override
  String get quickInput => 'Быстрый ввод';

  @override
  String get additionalInput => 'Добавить ещё';

  @override
  String get precisionInputHint =>
      'Перетащите, чтобы выбрать точное значение в мл.';

  @override
  String get quickInputHint =>
      'Нажмите на готовое значение, чтобы быстро добавить.';

  @override
  String addVolume(Object volume) {
    return 'Добавить $volume мл';
  }

  @override
  String get tapToAdd => 'Нажмите, чтобы добавить';

  @override
  String get reviewBeforeSubmit => 'Проверьте перед отправкой';

  @override
  String get submitAndStart => 'Отправить и начать записи';

  @override
  String completedProgress(Object current, Object total) {
    return 'Выполнено $current/$total';
  }

  @override
  String get previousQuestion => 'Назад';

  @override
  String get skip => 'Пропустить';

  @override
  String get nextQuestion => 'Далее';

  @override
  String get submittingShort => 'Отправка';

  @override
  String get searchAndSelect => 'Найти и выбрать';

  @override
  String get uncertain => 'Не уверена';

  @override
  String get uncertainOrForgot => 'Не уверена / не помню';

  @override
  String get preferNotToSay => 'Предпочитаю не отвечать';

  @override
  String get selectDate => 'Выбрать дату';

  @override
  String get exactDate => 'Точная дата';

  @override
  String get yearMonthOnly => 'Только год и месяц';

  @override
  String get year => 'Год';

  @override
  String get month => 'Месяц';

  @override
  String get analysisSubtitleActive => 'Риски и изменения цикла.';

  @override
  String loadFailedWithError(Object error) {
    return 'Не удалось загрузить: $error';
  }

  @override
  String get priorityRisks => 'Основные риски';

  @override
  String get allCycles => 'Все циклы';

  @override
  String get cycles => 'Циклы';

  @override
  String get noCycles => 'Пока нет циклов для анализа.';

  @override
  String get moreCycles => 'Ещё циклы';

  @override
  String get riskLinkCopied => 'Ссылка на источник скопирована';

  @override
  String get sharing => 'Отправка...';

  @override
  String get share => 'Поделиться';

  @override
  String get scoreUnit => 'балл.';

  @override
  String get regularity => 'Регулярность';

  @override
  String get recentCycle => 'Последний цикл';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · дней: $days · $volume мл$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · интервал, дней: $days';
  }

  @override
  String get sourceAcogVital =>
      'ACOG: менструальный цикл как показатель жизненно важных функций';

  @override
  String get sourceMayoCycle => 'Mayo Clinic: основы менструального цикла';

  @override
  String get sourceCdcHeavy => 'CDC: обильные менструальные кровотечения';

  @override
  String get sourceNhsHeavy => 'NHS: обильные менструации';

  @override
  String get sourceMayoHeavy =>
      'Mayo Clinic: обильные менструальные кровотечения';

  @override
  String get sourceWhoEndometriosis => 'ВОЗ: эндометриоз';

  @override
  String get ritualRecordSavedTitle => 'Записано';

  @override
  String get ritualRecordSavedBody =>
      'Сегодняшние данные о вашем теле надёжно сохранены.';

  @override
  String get ritualFirstRecordTitle => 'Ваша первая запись';

  @override
  String get ritualFirstRecordBody =>
      'Здесь начинается история вашего тела. Продолжайте — и закономерности проявятся.';

  @override
  String get ritualOnboardingTitle => 'Ваш профиль готов';

  @override
  String get ritualOnboardingBody =>
      'С этого момента каждая запись помогает лучше понимать себя.';

  @override
  String get suggestEntry => 'Предложить идею';

  @override
  String get suggestBody =>
      'Что-то неудобно или не хватает какой-то функции? Команда читает каждое сообщение.';

  @override
  String get suggestHint =>
      'Опишите свою идею или проблему, с которой столкнулись…';

  @override
  String get suggestSend => 'Отправить';

  @override
  String get suggestThanks => 'Ваше предложение получено. Мы читаем каждое.';

  @override
  String get suggestFailed => 'Не удалось отправить. Попробуйте ещё раз.';
}
