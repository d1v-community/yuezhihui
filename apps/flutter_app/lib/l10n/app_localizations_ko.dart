// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline => '이메일 인증으로 로그인하고, 매일의 기록을 시작하세요.';

  @override
  String get connecting => '연결 중...';

  @override
  String get continueAction => '계속';

  @override
  String get login => '로그인';

  @override
  String get logout => '로그아웃';

  @override
  String get email => '이메일';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => '인증번호 받기';

  @override
  String get verificationCode => '인증번호';

  @override
  String get verifyAndLogin => '인증하고 로그인';

  @override
  String get resendCode => '재전송';

  @override
  String get verifyEmail => '이메일 인증';

  @override
  String get enterEmail => '이메일 입력';

  @override
  String get editEmail => '수정';

  @override
  String get clearEmail => '이메일 지우기';

  @override
  String get enterCode => '인증번호 입력';

  @override
  String get codePlaceholder => '6자리 인증번호 입력';

  @override
  String get pasteCode => '인증번호 붙여넣기';

  @override
  String get resendAvailable => '인증번호를 다시 받을 수 있어요';

  @override
  String resendCountdown(int seconds) {
    return '$seconds초 후 재전송';
  }

  @override
  String get devCode => '개발 환경 인증번호';

  @override
  String get codeCopied => '인증번호를 복사했어요';

  @override
  String get copyCode => '인증번호 복사';

  @override
  String get fillAndLogin => '입력하고 로그인';

  @override
  String get browseEncyclopedia => '백과 둘러보기';

  @override
  String get codeResent => '새 인증번호를 보냈어요';

  @override
  String get clipboardCodeMissing => '클립보드에 6자리 인증번호가 없어요';

  @override
  String get emailCodeLogin => '이메일 인증번호로 로그인';

  @override
  String get codeSentDescription => '6자리 인증번호를 이메일로 보냈어요.';

  @override
  String get verificationStep => '인증';

  @override
  String get sendCodeFailed => '인증번호를 보내지 못했어요. 다시 시도해 주세요.';

  @override
  String get invalidOrExpiredCode => '인증번호가 올바르지 않거나 만료되었어요.';

  @override
  String get loginFailed => '로그인하지 못했어요. 다시 시도해 주세요.';

  @override
  String get unexpectedError => '문제가 발생했어요. 다시 시도해 주세요.';

  @override
  String get codeSentHint => '이 이메일로 인증번호를 보냈어요.';

  @override
  String get marketingHint => '마케팅 이메일은 보내지 않아요.';

  @override
  String get invalidEmail => '올바른 이메일 주소를 입력해 주세요.';

  @override
  String get invalidCode => '6자리 인증번호를 입력해 주세요.';

  @override
  String get loadFailed => '불러오지 못했어요. 다시 시도해 주세요.';

  @override
  String get homeTab => '오늘';

  @override
  String get analysisTab => '분석';

  @override
  String get encyclopediaTab => '백과';

  @override
  String get settingsTab => '설정';

  @override
  String get homeTitle => '매일 기록';

  @override
  String get homeSubtitle => 'Taro 앱의 가벼운 카드 레이아웃과 부드러운 배경을 그대로 유지해요.';

  @override
  String get openOnboarding => '설문 계속하기';

  @override
  String get viewAnalysis => '분석 보기';

  @override
  String get todaySummary => '오늘';

  @override
  String get signedInAs => '로그인 계정';

  @override
  String get analysisTitle => '분석';

  @override
  String get analysisSubtitle => '기록을 주기별로 묶어 추세와 위험 신호를 알려드려요.';

  @override
  String get startAnalysis => '분석 시작';

  @override
  String get healthScore => '건강 점수';

  @override
  String get cycleCount => '주기 수';

  @override
  String get trend => '추세';

  @override
  String get settingsTitle => '설정';

  @override
  String get settingsSubtitle => '계정, 개인정보, 기록 설정';

  @override
  String get signedInAccount => '로그인한 계정';

  @override
  String get accountSection => '계정';

  @override
  String get privacyLanguageSection => '개인정보 및 언어';

  @override
  String get recordDisplaySection => '기록 표시';

  @override
  String get supportFeedbackSection => '지원 및 의견';

  @override
  String get nickname => '닉네임';

  @override
  String get nicknameSaved => '닉네임을 저장했어요';

  @override
  String get saving => '저장 중...';

  @override
  String get saveNickname => '닉네임 저장';

  @override
  String get tamponHabit => '탐폰을 사용해요';

  @override
  String get tamponHabitHint => '계정에 동기화되며, 홈 화면에 탐폰 기록을 표시할지 정해요';

  @override
  String get showTamponRecords => '탐폰 기록 표시';

  @override
  String get hideTamponRecords => '탐폰 기록 숨기기';

  @override
  String researchConsent(Object status) {
    return '연구 동의: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return '연구 동의 상태: $status';
  }

  @override
  String get consentAgreed => '동의함';

  @override
  String get consentDeclined => '동의하지 않음';

  @override
  String get consentNotSet => '미설정';

  @override
  String get consentUnavailable => '확인 불가';

  @override
  String get editResearchConsent => '연구 동의 변경';

  @override
  String get savingPreferences => '설정 저장 중...';

  @override
  String get preferencesSaveFailed => '저장하지 못해 이전 설정으로 되돌렸어요.';

  @override
  String get displaySettingsSaved => '표시 설정을 저장했어요';

  @override
  String get inputModeSaved => '입력 방식을 저장했어요';

  @override
  String get showPadModule => '생리대 항목 표시';

  @override
  String get showPadModuleHint => '홈 화면 표시에만 적용되며, 저장된 기록에는 영향이 없어요';

  @override
  String get showRealtimeBleeding => '실시간 월경량 표시';

  @override
  String get showRealtimeBleedingHint => '합계만 숨기며, 기록과 분석에는 영향이 없어요';

  @override
  String get inputMode => '입력 모드';

  @override
  String get inputModeHint =>
      '정밀 모드에서는 슬라이더로 월경량을 세밀하게 조절해요. 빠른 모드에서는 버튼을 눌러 바로 추가해요.';

  @override
  String get padPrecisionMode => '생리대 정밀 모드';

  @override
  String get tamponPrecisionMode => '탐폰 정밀 모드';

  @override
  String get dragSliderInput => '슬라이더로 기록';

  @override
  String get quickButtonInput => '버튼으로 빠르게 추가';

  @override
  String get padPrecisionPreview => '생리대 정밀 모드 미리보기';

  @override
  String get tamponPrecisionPreview => '탐폰 정밀 모드 미리보기';

  @override
  String get previewSpecifications => '사이즈와 월경량 미리보기';

  @override
  String get previewTamponHeight => '흡수량 종류와 흡수 높이 미리보기';

  @override
  String get previewEnabledEffect => '켰을 때의 화면 미리보기';

  @override
  String get padPreviewTitle => '생리대 · 정밀 모드 미리보기';

  @override
  String get tamponPreviewTitle => '탐폰 · 정밀 모드 미리보기';

  @override
  String get precisionEnabledCaption =>
      '정밀 입력이 켜져 있어요. 홈 화면에서도 같은 사이즈와 슬라이더를 사용해요.';

  @override
  String get tamponPrecisionEnabledCaption =>
      '정밀 입력이 켜져 있어요. 월경량에 따라 흡수 높이가 달라져요.';

  @override
  String get quickModeCaption =>
      '지금은 빠른 모드예요. 정밀 모드를 켜면 홈 화면에서 슬라이더로 입력할 수 있어요.';

  @override
  String get padUnit => 'mL / 개';

  @override
  String get tamponUnit => 'mL / 개';

  @override
  String get padLiner => '팬티라이너';

  @override
  String get padDay => '중형';

  @override
  String get padNight => '오버나이트';

  @override
  String get padPants => '입는 생리대';

  @override
  String get tamponMini => '미니';

  @override
  String get tamponRegular => '레귤러';

  @override
  String get tamponLarge => '라지';

  @override
  String get tamponSuper => '슈퍼';

  @override
  String get pad => '생리대';

  @override
  String get tampon => '탐폰';

  @override
  String bleedingVolume(Object volume) {
    return '월경량 $volume';
  }

  @override
  String get volumeLow => '적음';

  @override
  String get volumeMedium => '보통';

  @override
  String get volumeHigh => '많음';

  @override
  String get preview => '미리보기';

  @override
  String get done => '완료';

  @override
  String get submitFeedback => '의견 보내기';

  @override
  String get deleteAccount => '계정 삭제';

  @override
  String get deleteAccountDescription =>
      '계정을 삭제하면 즉시 로그아웃돼요. 같은 이메일로 다시 가입하면 새 계정이 만들어지며, 현재 데이터는 복원되지 않아요.';

  @override
  String get confirmCurrentEmail => '삭제를 확인하려면 현재 이메일을 입력하세요:';

  @override
  String get confirmEmail => '이메일 확인';

  @override
  String get deletingAccountState => '계정을 삭제하고 현재 세션을 정리하는 중...';

  @override
  String get cancel => '취소';

  @override
  String get deleting => '삭제 중...';

  @override
  String get confirmDelete => '삭제 확인';

  @override
  String get confirmDeleteEmailError => '삭제를 확인하려면 현재 로그인한 이메일을 입력하세요';

  @override
  String get accountDeleted => '계정을 삭제했어요. 다시 가입하면 새 계정이 만들어져요.';

  @override
  String get guestBanner => '게스트 모드: 백과는 볼 수 있지만, 기록과 분석은 로그인이 필요해요.';

  @override
  String get goToLogin => '로그인';

  @override
  String get continueAfterLogin => '로그인하고 계속하기';

  @override
  String get loginRequired => '이 기능은 로그인 후 사용할 수 있어요.';

  @override
  String get loginBenefitDescription =>
      '로그인하면 매일의 기록을 저장하고, 분석을 확인하고, 여러 기기에서 데이터를 동기화할 수 있어요.';

  @override
  String get loginBenefitRecords => '기록을 안전하게 보관';

  @override
  String get loginBenefitAnalysis => '주기 분석 자동 생성';

  @override
  String get loginBenefitSync => '여러 기기에서 동기화';

  @override
  String get browseFirst => '먼저 둘러보기';

  @override
  String get language => '언어';

  @override
  String get languageSystem => '시스템 설정';

  @override
  String get languageZh => '중국어';

  @override
  String get languageEn => 'English';

  @override
  String get apiBaseUrl => 'API 기본 URL';

  @override
  String get copyTokenHint => 'Flutter 클라이언트는 Bearer 토큰 인증을 사용하며 쿠키에 의존하지 않아요.';

  @override
  String get loggedOut => '로그아웃했어요';

  @override
  String get onboardingTitle => '시작 설문';

  @override
  String get onboardingSubtitle =>
      '저장소에는 이미 설문 API가 모두 갖춰져 있어요. Flutter는 우선 임시 페이지를 두고, 이후 Taro 흐름을 따라 구현할 수 있어요.';

  @override
  String get goToHome => '홈으로';

  @override
  String get unknown => '미설정';

  @override
  String get authenticated => '로그인됨';

  @override
  String get notAuthenticated => '로그아웃됨';

  @override
  String get useTampon => '탐폰 항목 사용';

  @override
  String get refresh => '새로고침';

  @override
  String get loading => '불러오는 중...';

  @override
  String get retry => '다시 시도';

  @override
  String get guestGateTitle => '로그인이 필요해요';

  @override
  String get guestGateDescription => '백과는 누구나 볼 수 있어요. 기록, 분석, 설정은 로그인이 필요해요.';

  @override
  String get backToEncyclopedia => '백과로 돌아가기';

  @override
  String get feedbackTitle => '의견 보내기';

  @override
  String get feedbackType => '문제 유형';

  @override
  String get feedbackBug => '오류';

  @override
  String get feedbackExperience => '사용성';

  @override
  String get feedbackFeature => '기능 제안';

  @override
  String get feedbackContent => '콘텐츠';

  @override
  String get feedbackOther => '기타';

  @override
  String get feedbackSubmitted => '보냈어요';

  @override
  String get feedbackDraftRestored => '이전 임시 저장 내용을 불러왔어요';

  @override
  String get feedbackDraftHint => '입력 내용은 자동으로 임시 저장돼요';

  @override
  String feedbackDraftSaved(Object time) {
    return '임시 저장됨 $time';
  }

  @override
  String get feedbackDescription => '내용';

  @override
  String get feedbackDescriptionHint => '어떤 작업을 했는지, 기대한 결과와 실제 결과를 적어 주세요';

  @override
  String get feedbackSpecificHint => '구체적으로 적어 주실수록 확인이 쉬워요';

  @override
  String get feedbackMinimumHint => '5자 이상 입력해 주세요';

  @override
  String get feedbackContact => '연락처 (선택)';

  @override
  String get feedbackContactHint => '이메일 / 카카오톡 / 전화번호';

  @override
  String get submitting => '보내는 중...';

  @override
  String get cycleDetail => '주기 상세';

  @override
  String get cycleShareCopied => '주기 공유 경로를 복사했어요';

  @override
  String get cycleSummaryCopied => '주기 요약을 복사했어요';

  @override
  String get copyCycleSummary => '주기 요약 복사';

  @override
  String get explanationLinkCopied => '설명 링크를 복사했어요';

  @override
  String get dailyDetails => '일별 상세';

  @override
  String get noBleedingDays => '이 주기에는 기록된 출혈일이 없어요.';

  @override
  String get productSettlement => '생리용품 요약';

  @override
  String get cycleLoadFailed => '주기 상세를 불러오지 못했어요';

  @override
  String daysAndVolume(Object days, Object volume) {
    return '$days일 · ${volume}mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return '색 $color · 덩어리 $clot · 증상 $symptoms';
  }

  @override
  String get notRecorded => '기록 없음';

  @override
  String get level => '수준';

  @override
  String get distribution => '분포';

  @override
  String get color => '색';

  @override
  String get clot => '핏덩어리';

  @override
  String get distributionAbnormal => '분포 주의';

  @override
  String get colorAbnormal => '색 주의';

  @override
  String get clotAbnormal => '핏덩어리 주의';

  @override
  String get trendStable => '전체 추세가 안정적이에요';

  @override
  String summaryHighlights(Object highlights) {
    return '주요 내용: $highlights';
  }

  @override
  String get encyclopediaTitle => '백과';

  @override
  String get encyclopediaSubtitle => '월경량, 위험 신호, 변화를 이해해요.';

  @override
  String get encyclopediaNote => '건강 노트';

  @override
  String get encyclopediaHeroTitle => '월경량을 정확히 알기';

  @override
  String get encyclopediaHeroBody => '월경량은 이해할 수 있고, 가늠할 수도 있어요. 실제 건강 신호예요.';

  @override
  String get copiedLink => '링크를 복사했어요';

  @override
  String get collapse => '접기';

  @override
  String get expand => '펼치기';

  @override
  String get keyPoints => '핵심 정리';

  @override
  String get redFlags => '위험 신호';

  @override
  String get kbVitalTag => '기록';

  @override
  String get kbVitalTitle => '월경은 활력 징후예요';

  @override
  String get kbVitalLead => '주기, 월경량, 색, 통증, 출혈 양상 모두가 몸이 보내는 신호예요.';

  @override
  String get kbVitalBody1 =>
      '매달의 월경을 건강 스냅숏으로 여기면 과다월경, 빈혈 위험, 지속되는 통증을 더 일찍 알아챌 수 있어요.';

  @override
  String get kbVitalBody2 => '꾸준히 기록하면 막연한 증상이 비교 가능한 데이터가 되어 의료진과 상담하기 쉬워져요.';

  @override
  String get kbVitalBullet1 => '걱정은 내려놓고, 변화를 또렷하게 보기 위해 기록해요';

  @override
  String get kbVitalBullet2 => '하루의 이상보다 반복되는 패턴이 더 중요해요';

  @override
  String get kbVitalBullet3 => '변화를 명확하게 설명할수록 판단이 쉬워져요';

  @override
  String get kbNormalTag => '기초 지식';

  @override
  String get kbNormalTitle => '일반적인 범위를 알면 변화가 보여요';

  @override
  String get kbNormalLead => '월경이 정상인지는 했는지 안 했는지만으로 알 수 없어요.';

  @override
  String get kbNormalBody =>
      '주기, 기간, 양, 핏덩어리, 색, 통증을 함께 살펴보세요. 갑작스러운 변화는 주의가 필요해요.';

  @override
  String get kbNormalBullet1 => '주기는 21~35일이 흔해요. 나만의 패턴이 중요해요';

  @override
  String get kbNormalBullet2 =>
      '월경 기간은 보통 3~7일이에요. 8일 넘게 출혈이 이어지면 월경 기간이 긴 것이므로 주의가 필요해요';

  @override
  String get kbNormalBullet3 => '한 주기 20~80mL가 일반적이에요. 훨씬 많다면 위험 신호일 수 있어요';

  @override
  String get kbNormalBullet4 =>
      '큰 핏덩어리가 자주 나오거나, 피로·어지럼증, 밤사이 새는 일이 있다면 기록해 두세요';

  @override
  String get kbRiskTag => '위험';

  @override
  String get kbRiskTitle => '과다월경은 놓치기 쉬워요';

  @override
  String get kbRiskLead => '양이 많다고 건강하다는 뜻은 아니에요. 참고 넘기지 마세요.';

  @override
  String get kbRiskBody =>
      '생리용품을 자주 갈아야 하거나, 잠이나 일에 지장이 있거나, 피로와 어지럼증이 있다면 주의하세요.';

  @override
  String get kbRiskFlag1 => '몇 시간 동안 연속으로 매시간 생리대나 탐폰이 흠뻑 젖어요';

  @override
  String get kbRiskFlag2 => '밤중에 일어나 갈아야 하거나 여러 생리용품을 함께 써요';

  @override
  String get kbRiskFlag3 => '출혈이 7일 넘게 이어져 일상에 지장이 있어요';

  @override
  String get kbRiskFlag4 => '피로, 어지럼증, 두근거림, 숨참이 있어요';

  @override
  String get kbTrackTag => '체크리스트';

  @override
  String get kbTrackTitle => '기록하면 좋은 6가지 항목';

  @override
  String get kbTrackLead => '적은 항목이라도 꾸준히 기록하면 충분해요.';

  @override
  String get kbTrackBody => '이 항목들이 추세 분석과 위험 알림에 도움이 돼요.';

  @override
  String get kbTrackBullet1 => '시작일, 종료일, 기간';

  @override
  String get kbTrackBullet2 => '하루 월경량 또는 생리용품 교체 빈도';

  @override
  String get kbTrackBullet3 => '색과 핏덩어리';

  @override
  String get kbTrackBullet4 => '통증 정도와 약 복용 여부';

  @override
  String get kbTrackBullet5 => '월경 기간 외 출혈';

  @override
  String get kbTrackBullet6 => '컨디션과 수면 변화';

  @override
  String get homeSubtitleActive => '날마다 기록해요. 임시 저장은 자동으로 돼요.';

  @override
  String get firstDayGuide => '가장 최근 시작일로 이동했어요. 이날부터 기록해 보세요.';

  @override
  String get earliestDateReached => '가장 이른 날짜예요';

  @override
  String get todayReached => '이미 오늘이에요';

  @override
  String deletedEvent(Object target) {
    return '$target 삭제됨';
  }

  @override
  String get undo => '되돌리기';

  @override
  String get editEvent => '기록 수정';

  @override
  String get padType => '생리대 종류';

  @override
  String get tamponModel => '탐폰 종류';

  @override
  String get clotType => '핏덩어리 크기';

  @override
  String get smallClot => '작은 핏덩어리';

  @override
  String get largeClot => '큰 핏덩어리';

  @override
  String get delete => '삭제';

  @override
  String get saveChanges => '변경 사항 저장';

  @override
  String get recordSaved => '기록을 저장했어요';

  @override
  String get recordSaveFailedDraftKept => '제출하지 못했어요. 변경 사항은 기기에 임시 저장되어 있어요.';

  @override
  String get recentDays => '최근 14일';

  @override
  String get dateStripHint => '날짜를 눌러 이동하세요. 점은 색, 숫자는 양을 나타내요.';

  @override
  String get previousDay => '전날';

  @override
  String get nextDay => '다음 날';

  @override
  String get today => '오늘';

  @override
  String get switching => '이동 중';

  @override
  String get todayLimit => '오늘이에요';

  @override
  String get markColorAndClots => '색과 핏덩어리 표시';

  @override
  String get colorAndSymptoms => '색과 증상';

  @override
  String get addSmallClot => '+ 작은 핏덩어리';

  @override
  String get addLargeClot => '+ 큰 핏덩어리';

  @override
  String get recordedItems => '기록한 항목';

  @override
  String get todayRecords => '오늘의 기록';

  @override
  String get noRecordsToday => '오늘은 아직 기록이 없어요.';

  @override
  String get saveRecord => '기록 저장';

  @override
  String get synced => '동기화됨';

  @override
  String symptomEvent(Object name) {
    return '증상 · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return '생리대 · $type · ${volume}mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return '탐폰 · $model · ${volume}mL';
  }

  @override
  String quotedEvent(Object name) {
    return '‘$name’';
  }

  @override
  String get symptom => '증상';

  @override
  String get padRecord => '생리대 기록';

  @override
  String get tamponRecord => '탐폰 기록';

  @override
  String get colorPink => '분홍';

  @override
  String get colorRed => '빨강';

  @override
  String get colorRust => '적갈색';

  @override
  String get colorDark => '검붉은색';

  @override
  String get colorBrown => '갈색';

  @override
  String get draftPending => '제출 전 임시 저장';

  @override
  String todayTotal(Object volume) {
    return '오늘 합계 ${volume}mL';
  }

  @override
  String get realtimeVolumeHidden => '실시간 월경량 숨김';

  @override
  String get clotEstimate => '핏덩어리 추정';

  @override
  String get syncing => '동기화 중';

  @override
  String draftSavedAt(Object time) {
    return '임시 저장됨 $time';
  }

  @override
  String syncedAt(Object time) {
    return '동기화됨 $time';
  }

  @override
  String get cloudRecord => '클라우드 기록';

  @override
  String get quickInput => '빠른 추가';

  @override
  String get additionalInput => '더 추가';

  @override
  String get precisionInputHint => '드래그해서 정확한 mL 값을 골라요.';

  @override
  String get quickInputHint => '미리 정해진 값을 눌러 빠르게 추가해요.';

  @override
  String addVolume(Object volume) {
    return '${volume}mL 추가';
  }

  @override
  String get tapToAdd => '눌러서 추가';

  @override
  String get reviewBeforeSubmit => '제출 전 확인';

  @override
  String get submitAndStart => '제출하고 기록 시작';

  @override
  String completedProgress(Object current, Object total) {
    return '$current/$total 완료';
  }

  @override
  String get previousQuestion => '이전';

  @override
  String get skip => '건너뛰기';

  @override
  String get nextQuestion => '다음';

  @override
  String get submittingShort => '제출 중';

  @override
  String get searchAndSelect => '검색해서 선택';

  @override
  String get uncertain => '잘 모르겠어요';

  @override
  String get uncertainOrForgot => '잘 모르겠어요 / 기억나지 않아요';

  @override
  String get preferNotToSay => '답하고 싶지 않아요';

  @override
  String get selectDate => '날짜 선택';

  @override
  String get exactDate => '정확한 날짜';

  @override
  String get yearMonthOnly => '연도와 월만';

  @override
  String get year => '연도';

  @override
  String get month => '월';

  @override
  String get analysisSubtitleActive => '위험 신호와 주기 변화를 확인해요.';

  @override
  String loadFailedWithError(Object error) {
    return '불러오지 못했어요: $error';
  }

  @override
  String get priorityRisks => '주의할 위험 신호';

  @override
  String get allCycles => '전체 주기';

  @override
  String get cycles => '주기';

  @override
  String get noCycles => '아직 분석할 수 있는 주기가 없어요.';

  @override
  String get moreCycles => '주기 더 보기';

  @override
  String get riskLinkCopied => '참고 링크를 복사했어요';

  @override
  String get sharing => '공유 중...';

  @override
  String get share => '공유';

  @override
  String get scoreUnit => '점';

  @override
  String get regularity => '규칙성';

  @override
  String get recentCycle => '최근 주기';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · $days일 · ${volume}mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · $days일 간격';
  }

  @override
  String get sourceAcogVital => 'ACOG: 활력 징후로서의 월경 주기';

  @override
  String get sourceMayoCycle => 'Mayo Clinic: 월경 주기 기초';

  @override
  String get sourceCdcHeavy => 'CDC: 과다월경';

  @override
  String get sourceNhsHeavy => 'NHS: 과다월경';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic: 과다월경';

  @override
  String get sourceWhoEndometriosis => 'WHO: 자궁내막증';

  @override
  String get ritualRecordSavedTitle => '기록했어요';

  @override
  String get ritualRecordSavedBody => '오늘의 몸 데이터를 안전하게 저장했어요.';

  @override
  String get ritualFirstRecordTitle => '첫 번째 기록';

  @override
  String get ritualFirstRecordBody =>
      '여기서부터 당신의 몸 데이터가 시작돼요. 꾸준히 기록하면 패턴이 보이기 시작해요.';

  @override
  String get ritualOnboardingTitle => '나의 몸 프로필이 만들어졌어요';

  @override
  String get ritualOnboardingBody => '이제부터 하나하나의 기록이 나를 조금 더 이해하는 데 도움이 될 거예요.';

  @override
  String get suggestEntry => '개발자에게 제안하기';

  @override
  String get suggestBody => '불편한 점이 있거나 있었으면 하는 기능이 있나요? 모든 메시지를 꼼꼼히 읽고 있어요.';

  @override
  String get suggestHint => '아이디어나 겪은 문제를 적어 주세요…';

  @override
  String get suggestSend => '보내기';

  @override
  String get suggestThanks => '제안이 개발팀에 잘 전달됐어요. 하나하나 꼼꼼히 읽을게요.';

  @override
  String get suggestFailed => '보내지 못했어요. 다시 시도해 주세요.';
}
