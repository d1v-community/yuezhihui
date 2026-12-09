// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline => 'メール認証でログインして、毎日の記録を始めましょう。';

  @override
  String get connecting => '接続中...';

  @override
  String get continueAction => '続ける';

  @override
  String get login => 'ログイン';

  @override
  String get logout => 'ログアウト';

  @override
  String get email => 'メールアドレス';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'コードを送信';

  @override
  String get verificationCode => '認証コード';

  @override
  String get verifyAndLogin => '認証してログイン';

  @override
  String get resendCode => '再送信';

  @override
  String get verifyEmail => 'メールアドレスを確認';

  @override
  String get enterEmail => 'メールアドレスを入力';

  @override
  String get editEmail => '変更';

  @override
  String get clearEmail => 'メールアドレスを消去';

  @override
  String get enterCode => '認証コードを入力';

  @override
  String get codePlaceholder => '6桁のコードを入力';

  @override
  String get pasteCode => 'コードを貼り付け';

  @override
  String get resendAvailable => 'コードを再送信できます';

  @override
  String resendCountdown(int seconds) {
    return '$seconds秒後に再送信できます';
  }

  @override
  String get devCode => '開発環境の認証コード';

  @override
  String get codeCopied => '認証コードをコピーしました';

  @override
  String get copyCode => 'コードをコピー';

  @override
  String get fillAndLogin => '入力してログイン';

  @override
  String get browseEncyclopedia => '百科を見る';

  @override
  String get codeResent => '新しい認証コードを送信しました';

  @override
  String get clipboardCodeMissing => 'クリップボードに6桁のコードがありません';

  @override
  String get emailCodeLogin => 'メール認証コードでログイン';

  @override
  String get codeSentDescription => '6桁の認証コードをメールで送信しました。';

  @override
  String get verificationStep => '認証';

  @override
  String get sendCodeFailed => '認証コードを送信できませんでした。もう一度お試しください。';

  @override
  String get invalidOrExpiredCode => '認証コードが無効か、有効期限が切れています。';

  @override
  String get loginFailed => 'ログインできませんでした。もう一度お試しください。';

  @override
  String get unexpectedError => 'エラーが発生しました。もう一度お試しください。';

  @override
  String get codeSentHint => 'このメールアドレスにコードを送信しました。';

  @override
  String get marketingHint => '広告メールは送信しません。';

  @override
  String get invalidEmail => '有効なメールアドレスを入力してください。';

  @override
  String get invalidCode => '6桁のコードを入力してください。';

  @override
  String get loadFailed => '読み込めませんでした。もう一度お試しください。';

  @override
  String get homeTab => '毎日';

  @override
  String get analysisTab => '分析';

  @override
  String get encyclopediaTab => '百科';

  @override
  String get settingsTab => '設定';

  @override
  String get homeTitle => '毎日の記録';

  @override
  String get homeSubtitle => 'Taro 版の軽やかなカードと柔らかな背景を引き継いでいます。';

  @override
  String get openOnboarding => '質問を続ける';

  @override
  String get viewAnalysis => '分析を見る';

  @override
  String get todaySummary => '今日の状態';

  @override
  String get signedInAs => 'ログイン中のアカウント';

  @override
  String get analysisTitle => '分析';

  @override
  String get analysisSubtitle => '記録は周期ごとにまとめられ、傾向やリスクのヒントが表示されます。';

  @override
  String get startAnalysis => '分析を始める';

  @override
  String get healthScore => '健康スコア';

  @override
  String get cycleCount => '周期数';

  @override
  String get trend => '傾向';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsSubtitle => 'アカウント、プライバシー、記録の設定。';

  @override
  String get signedInAccount => 'ログイン中のアカウント';

  @override
  String get accountSection => 'アカウント';

  @override
  String get privacyLanguageSection => 'プライバシーと言語';

  @override
  String get recordDisplaySection => '記録の表示';

  @override
  String get supportFeedbackSection => 'サポートとフィードバック';

  @override
  String get nickname => 'ニックネーム';

  @override
  String get nicknameSaved => 'ニックネームを保存しました';

  @override
  String get saving => '保存中...';

  @override
  String get saveNickname => 'ニックネームを保存';

  @override
  String get tamponHabit => 'タンポンを使っている';

  @override
  String get tamponHabitHint => 'アカウントに同期され、ホーム画面にタンポンの記録を表示するかどうかを切り替えます';

  @override
  String get showTamponRecords => 'タンポンの記録を表示';

  @override
  String get hideTamponRecords => 'タンポンの記録を非表示';

  @override
  String researchConsent(Object status) {
    return '研究への同意：$status';
  }

  @override
  String researchConsentStatus(Object status) {
    return '研究への同意状況：$status';
  }

  @override
  String get consentAgreed => '同意済み';

  @override
  String get consentDeclined => '同意しない';

  @override
  String get consentNotSet => '未設定';

  @override
  String get consentUnavailable => '取得できません';

  @override
  String get editResearchConsent => '研究への同意を変更';

  @override
  String get savingPreferences => '設定を保存中...';

  @override
  String get preferencesSaveFailed => '保存できませんでした。以前の設定に戻しました。';

  @override
  String get displaySettingsSaved => '表示設定を保存しました';

  @override
  String get inputModeSaved => '入力方法を保存しました';

  @override
  String get showPadModule => 'ナプキンの項目を表示';

  @override
  String get showPadModuleHint => 'ホーム画面の表示にのみ影響し、保存済みの記録には影響しません';

  @override
  String get showRealtimeBleeding => 'リアルタイムの経血量を表示';

  @override
  String get showRealtimeBleedingHint => '合計の表示を隠すだけで、記録や分析には影響しません';

  @override
  String get inputMode => '入力モード';

  @override
  String get inputModeHint =>
      '精密モードではスライダーで経血量を細かく調整します。クイックモードではボタンをタップして追加します。';

  @override
  String get padPrecisionMode => 'ナプキン精密モード';

  @override
  String get tamponPrecisionMode => 'タンポン精密モード';

  @override
  String get dragSliderInput => 'スライダーで入力';

  @override
  String get quickButtonInput => 'ボタンで手早く追加';

  @override
  String get padPrecisionPreview => 'ナプキン精密モードのプレビュー';

  @override
  String get tamponPrecisionPreview => 'タンポン精密モードのプレビュー';

  @override
  String get previewSpecifications => 'サイズと経血量のプレビューを見る';

  @override
  String get previewTamponHeight => 'タイプと吸収の高さのプレビューを見る';

  @override
  String get previewEnabledEffect => 'オンにしたときの表示をプレビュー';

  @override
  String get padPreviewTitle => 'ナプキン · 精密モードのプレビュー';

  @override
  String get tamponPreviewTitle => 'タンポン · 精密モードのプレビュー';

  @override
  String get precisionEnabledCaption =>
      '精密入力がオンになっています。ホーム画面でも同じサイズとスライダーを使います。';

  @override
  String get tamponPrecisionEnabledCaption =>
      '精密入力がオンになっています。経血量に応じて吸収の高さが変わります。';

  @override
  String get quickModeCaption =>
      '現在はクイックモードです。精密モードをオンにすると、ホーム画面でスライダー入力を使えます。';

  @override
  String get padUnit => 'mL / 枚';

  @override
  String get tamponUnit => 'mL / 本';

  @override
  String get padLiner => 'おりものシート';

  @override
  String get padDay => '昼用';

  @override
  String get padNight => '夜用';

  @override
  String get padPants => 'ショーツ型';

  @override
  String get tamponMini => 'ミニ';

  @override
  String get tamponRegular => 'レギュラー';

  @override
  String get tamponLarge => 'ラージ';

  @override
  String get tamponSuper => 'スーパー';

  @override
  String get pad => 'ナプキン';

  @override
  String get tampon => 'タンポン';

  @override
  String bleedingVolume(Object volume) {
    return '経血量 $volume';
  }

  @override
  String get volumeLow => '少';

  @override
  String get volumeMedium => '中';

  @override
  String get volumeHigh => '多';

  @override
  String get preview => 'プレビュー';

  @override
  String get done => '完了';

  @override
  String get submitFeedback => 'フィードバックを送信';

  @override
  String get deleteAccount => 'アカウントを削除';

  @override
  String get deleteAccountDescription =>
      'アカウントを削除するとすぐにログアウトされます。同じメールアドレスで再登録すると新しいアカウントが作成され、現在のデータは復元されません。';

  @override
  String get confirmCurrentEmail => '削除を確認するため、現在のメールアドレスを入力してください：';

  @override
  String get confirmEmail => 'メールアドレスを確認';

  @override
  String get deletingAccountState => 'アカウントを削除し、現在のセッションを消去しています...';

  @override
  String get cancel => 'キャンセル';

  @override
  String get deleting => '削除中...';

  @override
  String get confirmDelete => '削除する';

  @override
  String get confirmDeleteEmailError => '削除を確認するため、ログイン中のメールアドレスを入力してください';

  @override
  String get accountDeleted => 'アカウントを削除しました。再登録すると新しいアカウントが作成されます。';

  @override
  String get guestBanner => 'ゲストモード：百科は閲覧できますが、記録と分析にはログインが必要です。';

  @override
  String get goToLogin => 'ログイン';

  @override
  String get continueAfterLogin => 'ログインして続ける';

  @override
  String get loginRequired => 'この機能を使うにはログインしてください。';

  @override
  String get loginBenefitDescription =>
      'ログインすると、毎日の記録の保存、分析の確認、デバイス間でのデータ同期ができます。';

  @override
  String get loginBenefitRecords => '記録を安全に保存';

  @override
  String get loginBenefitAnalysis => '周期の分析を自動作成';

  @override
  String get loginBenefitSync => 'デバイス間で同期';

  @override
  String get browseFirst => 'まずは見てみる';

  @override
  String get language => '言語';

  @override
  String get languageSystem => 'システム設定';

  @override
  String get languageZh => '中国語';

  @override
  String get languageEn => 'English';

  @override
  String get apiBaseUrl => 'API ベース URL';

  @override
  String get copyTokenHint =>
      'Flutter クライアントは Bearer トークン認証を使用し、Cookie には依存しません。';

  @override
  String get loggedOut => 'ログアウトしました';

  @override
  String get onboardingTitle => 'はじめの質問';

  @override
  String get onboardingSubtitle =>
      'リポジトリには質問用 API が揃っています。Flutter 側はまず仮ページを用意し、その後 Taro の流れに合わせて実装できます。';

  @override
  String get goToHome => 'ホームへ';

  @override
  String get unknown => '未設定';

  @override
  String get authenticated => 'ログイン済み';

  @override
  String get notAuthenticated => '未ログイン';

  @override
  String get useTampon => 'タンポンの項目を有効にする';

  @override
  String get refresh => '更新';

  @override
  String get loading => '読み込み中...';

  @override
  String get retry => '再試行';

  @override
  String get guestGateTitle => 'ログインが必要です';

  @override
  String get guestGateDescription => '百科はどなたでも閲覧できます。記録・分析・設定にはログインが必要です。';

  @override
  String get backToEncyclopedia => '百科に戻る';

  @override
  String get feedbackTitle => 'フィードバック';

  @override
  String get feedbackType => '種類';

  @override
  String get feedbackBug => '不具合';

  @override
  String get feedbackExperience => '使いやすさ';

  @override
  String get feedbackFeature => '機能の要望';

  @override
  String get feedbackContent => '内容について';

  @override
  String get feedbackOther => 'その他';

  @override
  String get feedbackSubmitted => '送信しました';

  @override
  String get feedbackDraftRestored => '前回の下書きを復元しました';

  @override
  String get feedbackDraftHint => '下書きは自動で保存されます';

  @override
  String feedbackDraftSaved(Object time) {
    return '下書きを保存しました $time';
  }

  @override
  String get feedbackDescription => '内容';

  @override
  String get feedbackDescriptionHint => '行った操作、期待した結果、実際の結果を書いてください';

  @override
  String get feedbackSpecificHint => '具体的に書いていただくと調査しやすくなります';

  @override
  String get feedbackMinimumHint => '5文字以上入力してください';

  @override
  String get feedbackContact => '連絡先（任意）';

  @override
  String get feedbackContactHint => 'メール / LINE / 電話番号';

  @override
  String get submitting => '送信中...';

  @override
  String get cycleDetail => '周期の詳細';

  @override
  String get cycleShareCopied => '周期の共有パスをコピーしました';

  @override
  String get cycleSummaryCopied => '周期のまとめをコピーしました';

  @override
  String get copyCycleSummary => '周期のまとめをコピー';

  @override
  String get explanationLinkCopied => '解説リンクをコピーしました';

  @override
  String get dailyDetails => '日ごとの詳細';

  @override
  String get noBleedingDays => 'この周期には出血日の記録がありません。';

  @override
  String get productSettlement => '生理用品のまとめ';

  @override
  String get cycleLoadFailed => '周期の詳細を読み込めませんでした';

  @override
  String daysAndVolume(Object days, Object volume) {
    return '$days日間 · ${volume}mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return '色 $color · 血のかたまり $clot · 症状 $symptoms';
  }

  @override
  String get notRecorded => '記録なし';

  @override
  String get level => 'レベル';

  @override
  String get distribution => '分布';

  @override
  String get color => '色';

  @override
  String get clot => '血のかたまり';

  @override
  String get distributionAbnormal => '分布に注意';

  @override
  String get colorAbnormal => '色に注意';

  @override
  String get clotAbnormal => '血のかたまりに注意';

  @override
  String get trendStable => '全体的に安定しています';

  @override
  String summaryHighlights(Object highlights) {
    return 'ポイント：$highlights';
  }

  @override
  String get encyclopediaTitle => '百科';

  @override
  String get encyclopediaSubtitle => '経血量、リスク、変化を理解する。';

  @override
  String get encyclopediaNote => '健康ノート';

  @override
  String get encyclopediaHeroTitle => '経血量をはっきり知る';

  @override
  String get encyclopediaHeroBody => '経血量は、理解することも見積もることもできます。体からの確かな健康のサインです。';

  @override
  String get copiedLink => 'リンクをコピーしました';

  @override
  String get collapse => '閉じる';

  @override
  String get expand => '開く';

  @override
  String get keyPoints => 'ポイント';

  @override
  String get redFlags => '注意すべきサイン';

  @override
  String get kbVitalTag => '記録';

  @override
  String get kbVitalTitle => '月経はバイタルサインのひとつ';

  @override
  String get kbVitalLead => '周期、経血量、色、痛み、出血のパターンはどれも体からのサインです。';

  @override
  String get kbVitalBody1 => '毎回の月経を月に一度の健康チェックと考えると、過多月経や貧血のリスク、続く痛みに早く気づけます。';

  @override
  String get kbVitalBody2 => '記録を続けることで、あいまいな症状を比較でき、医師に相談しやすいデータに変えられます。';

  @override
  String get kbVitalBullet1 => '変化を記録して、安心してはっきり把握する';

  @override
  String get kbVitalBullet2 => '1日の異変よりも、パターンが大切';

  @override
  String get kbVitalBullet3 => '変化を具体的に伝えるほど、判断しやすくなる';

  @override
  String get kbNormalTag => '基礎知識';

  @override
  String get kbNormalTitle => '一般的な範囲を知って変化に気づく';

  @override
  String get kbNormalLead => '月経は「来たかどうか」だけでは判断できません。';

  @override
  String get kbNormalBody => '周期、期間、量、血のかたまり、色、痛みをあわせて見ましょう。急な変化には注意が必要です。';

  @override
  String get kbNormalBullet1 => '周期は21〜35日が一般的。自分のリズムを知ることが大切';

  @override
  String get kbNormalBullet2 => '月経期間は多くが3〜7日。8日を超える出血は過長月経にあたり、注意が必要';

  @override
  String get kbNormalBullet3 => '1周期の経血量は20〜80mLが一般的。大きく超える場合はリスクのサインかも';

  @override
  String get kbNormalBullet4 => '大きな血のかたまりが頻繁に出る、だるさやめまい、夜間の漏れは記録しておきましょう';

  @override
  String get kbRiskTag => 'リスク';

  @override
  String get kbRiskTitle => '過多月経は見過ごされがち';

  @override
  String get kbRiskLead => '量が多いのは体が丈夫な証拠ではありません。我慢しないでください。';

  @override
  String get kbRiskBody => '生理用品を頻繁に替える必要がある、睡眠や仕事に支障がある、だるさやめまいがある場合は注意しましょう。';

  @override
  String get kbRiskFlag1 => '数時間続けて、1時間ごとにナプキンやタンポンがいっぱいになる';

  @override
  String get kbRiskFlag2 => '夜中に替える必要がある、または複数の生理用品を併用している';

  @override
  String get kbRiskFlag3 => '出血が7日を超え、日常生活に支障がある';

  @override
  String get kbRiskFlag4 => 'だるさ、めまい、動悸、息切れがある';

  @override
  String get kbTrackTag => 'チェックリスト';

  @override
  String get kbTrackTitle => '記録しておきたい6つの項目';

  @override
  String get kbTrackLead => '少しの項目でも、続ければ十分役立ちます。';

  @override
  String get kbTrackBody => 'これらの項目が傾向の分析やリスクのお知らせに役立ちます。';

  @override
  String get kbTrackBullet1 => '開始日、終了日、日数';

  @override
  String get kbTrackBullet2 => '毎日の経血量や生理用品を替える頻度';

  @override
  String get kbTrackBullet3 => '色と血のかたまり';

  @override
  String get kbTrackBullet4 => '痛みの強さと服薬の有無';

  @override
  String get kbTrackBullet5 => '月経以外の出血';

  @override
  String get kbTrackBullet6 => '体力や睡眠の変化';

  @override
  String get homeSubtitleActive => '毎日記録できます。下書きは自動で保存されます。';

  @override
  String get firstDayGuide => '直近の開始日に移動しました。まずこの日を記録しましょう。';

  @override
  String get earliestDateReached => '最も古い日付です';

  @override
  String get todayReached => 'すでに今日です';

  @override
  String deletedEvent(Object target) {
    return '$targetを削除しました';
  }

  @override
  String get undo => '元に戻す';

  @override
  String get editEvent => '記録を編集';

  @override
  String get padType => 'ナプキンの種類';

  @override
  String get tamponModel => 'タンポンのタイプ';

  @override
  String get clotType => '血のかたまりの種類';

  @override
  String get smallClot => '小さいかたまり';

  @override
  String get largeClot => '大きいかたまり';

  @override
  String get delete => '削除';

  @override
  String get saveChanges => '変更を保存';

  @override
  String get recordSaved => '記録を保存しました';

  @override
  String get recordSaveFailedDraftKept => '送信できませんでした。変更は端末の下書きに残っています。';

  @override
  String get recentDays => '過去14日間';

  @override
  String get dateStripHint => '日付をタップで切り替え。点は色、数字は量を表します。';

  @override
  String get previousDay => '前日';

  @override
  String get nextDay => '翌日';

  @override
  String get today => '今日';

  @override
  String get switching => '切り替え中';

  @override
  String get todayLimit => '今日に到達';

  @override
  String get markColorAndClots => '色と血のかたまりを記録';

  @override
  String get colorAndSymptoms => '色と症状';

  @override
  String get addSmallClot => '+ 小さいかたまり';

  @override
  String get addLargeClot => '+ 大きいかたまり';

  @override
  String get recordedItems => '記録した項目';

  @override
  String get todayRecords => '今日の記録';

  @override
  String get noRecordsToday => '今日はまだ記録がありません。';

  @override
  String get saveRecord => '記録を保存';

  @override
  String get synced => '同期済み';

  @override
  String symptomEvent(Object name) {
    return '症状 · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'ナプキン · $type · ${volume}mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'タンポン · $model · ${volume}mL';
  }

  @override
  String quotedEvent(Object name) {
    return '「$name」';
  }

  @override
  String get symptom => '症状';

  @override
  String get padRecord => 'ナプキンの記録';

  @override
  String get tamponRecord => 'タンポンの記録';

  @override
  String get colorPink => 'ピンク';

  @override
  String get colorRed => '赤';

  @override
  String get colorRust => '赤褐色';

  @override
  String get colorDark => '暗赤色';

  @override
  String get colorBrown => '茶色';

  @override
  String get draftPending => '未送信の下書き';

  @override
  String todayTotal(Object volume) {
    return '今日の合計 ${volume}mL';
  }

  @override
  String get realtimeVolumeHidden => 'リアルタイムの量は非表示';

  @override
  String get clotEstimate => '血のかたまりの推定';

  @override
  String get syncing => '同期中';

  @override
  String draftSavedAt(Object time) {
    return '下書きを保存しました $time';
  }

  @override
  String syncedAt(Object time) {
    return '同期しました $time';
  }

  @override
  String get cloudRecord => 'クラウドの記録';

  @override
  String get quickInput => 'クイック入力';

  @override
  String get additionalInput => '追加入力';

  @override
  String get precisionInputHint => 'ドラッグして mL を細かく選択します。';

  @override
  String get quickInputHint => 'プリセットをタップして手早く追加します。';

  @override
  String addVolume(Object volume) {
    return '${volume}mL を追加';
  }

  @override
  String get tapToAdd => 'タップで追加';

  @override
  String get reviewBeforeSubmit => '送信前に確認';

  @override
  String get submitAndStart => '送信して記録を始める';

  @override
  String completedProgress(Object current, Object total) {
    return '$current/$total 完了';
  }

  @override
  String get previousQuestion => '前へ';

  @override
  String get skip => 'スキップ';

  @override
  String get nextQuestion => '次へ';

  @override
  String get submittingShort => '送信中';

  @override
  String get searchAndSelect => '検索して選択';

  @override
  String get uncertain => 'わからない';

  @override
  String get uncertainOrForgot => 'わからない / 覚えていない';

  @override
  String get preferNotToSay => '回答しない';

  @override
  String get selectDate => '日付を選択';

  @override
  String get exactDate => '正確な日付';

  @override
  String get yearMonthOnly => '年と月のみ';

  @override
  String get year => '年';

  @override
  String get month => '月';

  @override
  String get analysisSubtitleActive => 'リスクと周期の変化を確認しましょう。';

  @override
  String loadFailedWithError(Object error) {
    return '読み込めませんでした：$error';
  }

  @override
  String get priorityRisks => '注意したいリスク';

  @override
  String get allCycles => 'すべての周期';

  @override
  String get cycles => '周期';

  @override
  String get noCycles => '分析できる周期はまだありません。';

  @override
  String get moreCycles => 'その他の周期';

  @override
  String get riskLinkCopied => '参考リンクをコピーしました';

  @override
  String get sharing => '共有中...';

  @override
  String get share => '共有';

  @override
  String get scoreUnit => '点';

  @override
  String get regularity => '規則性';

  @override
  String get recentCycle => '直近の周期';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · $days日間 · ${volume}mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · 間隔 $days日';
  }

  @override
  String get sourceAcogVital => 'ACOG：バイタルサインとしての月経周期';

  @override
  String get sourceMayoCycle => 'Mayo Clinic：月経周期の基礎知識';

  @override
  String get sourceCdcHeavy => 'CDC：過多月経';

  @override
  String get sourceNhsHeavy => 'NHS：過多月経';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic：過多月経';

  @override
  String get sourceWhoEndometriosis => 'WHO：子宮内膜症';

  @override
  String get ritualRecordSavedTitle => '記録しました';

  @override
  String get ritualRecordSavedBody => '今日の体のデータを安全に保存しました。';

  @override
  String get ritualFirstRecordTitle => 'はじめての記録';

  @override
  String get ritualFirstRecordBody => 'ここからあなたの体のデータが始まります。続けるうちに、パターンが見えてきます。';

  @override
  String get ritualOnboardingTitle => '体のプロフィールができました';

  @override
  String get ritualOnboardingBody => 'これからの記録ひとつひとつが、あなた自身をもっと知る手がかりになります。';

  @override
  String get suggestEntry => '開発者に提案する';

  @override
  String get suggestBody =>
      '使いにくいところや、あったらいいなと思う機能はありますか？いただいたメッセージはすべて読んでいます。';

  @override
  String get suggestHint => 'アイデアや困ったことを書いてください…';

  @override
  String get suggestSend => '送信';

  @override
  String get suggestThanks => 'ご提案は開発チームに届きました。ひとつひとつ大切に読んでいます。';

  @override
  String get suggestFailed => '送信できませんでした。もう一度お試しください。';
}
