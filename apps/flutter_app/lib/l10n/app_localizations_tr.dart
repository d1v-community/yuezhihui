// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline =>
      'E-postayla giriş yap, başlangıç adımlarını tamamla ve her gün kayıt tut.';

  @override
  String get connecting => 'Bağlanıyor...';

  @override
  String get continueAction => 'Devam et';

  @override
  String get login => 'Giriş yap';

  @override
  String get logout => 'Çıkış yap';

  @override
  String get email => 'E-posta';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'Kod gönder';

  @override
  String get verificationCode => 'Doğrulama kodu';

  @override
  String get verifyAndLogin => 'Doğrula ve giriş yap';

  @override
  String get resendCode => 'Tekrar gönder';

  @override
  String get verifyEmail => 'E-postayı doğrula';

  @override
  String get enterEmail => 'E-posta gir';

  @override
  String get editEmail => 'Düzenle';

  @override
  String get clearEmail => 'E-postayı temizle';

  @override
  String get enterCode => 'Doğrulama kodunu gir';

  @override
  String get codePlaceholder => '6 haneli kodu gir';

  @override
  String get pasteCode => 'Kodu yapıştır';

  @override
  String get resendAvailable => 'Kodu tekrar gönderebilirsin';

  @override
  String resendCountdown(int seconds) {
    return '$seconds sn sonra tekrar gönder';
  }

  @override
  String get devCode => 'Geliştirme doğrulama kodu';

  @override
  String get codeCopied => 'Doğrulama kodu kopyalandı';

  @override
  String get copyCode => 'Kodu kopyala';

  @override
  String get fillAndLogin => 'Doldur ve giriş yap';

  @override
  String get browseEncyclopedia => 'Ansiklopediye göz at';

  @override
  String get codeResent => 'Yeni bir doğrulama kodu gönderildi';

  @override
  String get clipboardCodeMissing => 'Panoda 6 haneli bir kod yok';

  @override
  String get emailCodeLogin => 'E-posta koduyla giriş yap';

  @override
  String get codeSentDescription =>
      'E-posta adresine 6 haneli bir doğrulama kodu gönderildi.';

  @override
  String get verificationStep => 'Doğrula';

  @override
  String get sendCodeFailed =>
      'Doğrulama kodu gönderilemedi. Lütfen tekrar dene.';

  @override
  String get invalidOrExpiredCode =>
      'Doğrulama kodu geçersiz veya süresi dolmuş.';

  @override
  String get loginFailed => 'Giriş yapılamadı. Lütfen tekrar dene.';

  @override
  String get unexpectedError => 'Bir şeyler ters gitti. Lütfen tekrar dene.';

  @override
  String get codeSentHint => 'Bu e-posta adresine bir kod gönderildi.';

  @override
  String get marketingHint => 'Pazarlama e-postası göndermiyoruz.';

  @override
  String get invalidEmail => 'Geçerli bir e-posta adresi gir.';

  @override
  String get invalidCode => '6 haneli kodu gir.';

  @override
  String get loadFailed => 'Yüklenemedi. Lütfen tekrar dene.';

  @override
  String get homeTab => 'Günlük';

  @override
  String get analysisTab => 'Analiz';

  @override
  String get encyclopediaTab => 'Ansiklopedi';

  @override
  String get settingsTab => 'Ayarlar';

  @override
  String get homeTitle => 'Günlük Kayıt';

  @override
  String get homeSubtitle =>
      'Taro uygulamasındaki hafif kart düzenini ve yumuşak arka planı korur.';

  @override
  String get openOnboarding => 'Ankete devam et';

  @override
  String get viewAnalysis => 'Analizi görüntüle';

  @override
  String get todaySummary => 'Bugün';

  @override
  String get signedInAs => 'Giriş yapılan hesap';

  @override
  String get analysisTitle => 'Analiz';

  @override
  String get analysisSubtitle =>
      'Kayıtlar döngülere ayrılır; eğilimler ve risk ipuçları sunulur.';

  @override
  String get startAnalysis => 'Analizi başlat';

  @override
  String get healthScore => 'Sağlık puanı';

  @override
  String get cycleCount => 'Döngü sayısı';

  @override
  String get trend => 'Eğilim';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsSubtitle => 'Hesap, gizlilik ve kayıt tercihleri.';

  @override
  String get signedInAccount => 'Giriş yapılmış hesap';

  @override
  String get accountSection => 'Hesap';

  @override
  String get privacyLanguageSection => 'Gizlilik ve dil';

  @override
  String get recordDisplaySection => 'Kayıt görünümü';

  @override
  String get supportFeedbackSection => 'Destek ve geri bildirim';

  @override
  String get nickname => 'Takma ad';

  @override
  String get nicknameSaved => 'Takma ad kaydedildi';

  @override
  String get saving => 'Kaydediliyor...';

  @override
  String get saveNickname => 'Takma adı kaydet';

  @override
  String get tamponHabit => 'Tampon kullanıyorum';

  @override
  String get tamponHabitHint =>
      'Hesabınla senkronize edilir ve tampon kaydının ana sayfada görünüp görünmeyeceğini belirler';

  @override
  String get showTamponRecords => 'Tampon kayıtlarını göster';

  @override
  String get hideTamponRecords => 'Tampon kayıtlarını gizle';

  @override
  String researchConsent(Object status) {
    return 'Araştırma onayı: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'Araştırma onayı durumu: $status';
  }

  @override
  String get consentAgreed => 'Onaylandı';

  @override
  String get consentDeclined => 'Reddedildi';

  @override
  String get consentNotSet => 'Belirtilmedi';

  @override
  String get consentUnavailable => 'Kullanılamıyor';

  @override
  String get editResearchConsent => 'Araştırma onayını düzenle';

  @override
  String get savingPreferences => 'Tercihler kaydediliyor...';

  @override
  String get preferencesSaveFailed =>
      'Kaydedilemedi. Önceki ayarlar geri yüklendi.';

  @override
  String get displaySettingsSaved => 'Görünüm ayarları kaydedildi';

  @override
  String get inputModeSaved => 'Giriş yöntemi kaydedildi';

  @override
  String get showPadModule => 'Ped modülünü göster';

  @override
  String get showPadModuleHint =>
      'Yalnızca ana sayfa görünümünü etkiler, kayıtlı verileri etkilemez';

  @override
  String get showRealtimeBleeding => 'Anlık kanama miktarını göster';

  @override
  String get showRealtimeBleedingHint =>
      'Yalnızca özeti gizler; kayıtları veya analizi etkilemez';

  @override
  String get inputMode => 'Giriş modu';

  @override
  String get inputModeHint =>
      'Hassas mod, kanama miktarını ayarlamak için kaydırıcı kullanır. Hızlı mod, dokunarak ekleme düğmeleri kullanır.';

  @override
  String get padPrecisionMode => 'Ped hassas modu';

  @override
  String get tamponPrecisionMode => 'Tampon hassas modu';

  @override
  String get dragSliderInput => 'Kaydetmek için kaydırıcıyı sürükle';

  @override
  String get quickButtonInput => 'Hızlı eklemek için düğmeye dokun';

  @override
  String get padPrecisionPreview => 'Ped hassas modu önizlemesi';

  @override
  String get tamponPrecisionPreview => 'Tampon hassas modu önizlemesi';

  @override
  String get previewSpecifications => 'Özellikleri ve miktar önizlemesini gör';

  @override
  String get previewTamponHeight =>
      'Boyutu ve emilim yüksekliği önizlemesini gör';

  @override
  String get previewEnabledEffect => 'Etkin modu önizle';

  @override
  String get padPreviewTitle => 'Ped · Hassas mod önizlemesi';

  @override
  String get tamponPreviewTitle => 'Tampon · Hassas mod önizlemesi';

  @override
  String get precisionEnabledCaption =>
      'Hassas giriş etkin. Ana sayfa aynı özellikleri ve kaydırıcı kontrollerini kullanır.';

  @override
  String get tamponPrecisionEnabledCaption =>
      'Hassas giriş etkin. Emilim yüksekliği kanama miktarına göre değişir.';

  @override
  String get quickModeCaption =>
      'Hızlı mod etkin. Ana sayfada kaydırıcıyla giriş için hassas modu aç.';

  @override
  String get padUnit => 'mL / ped';

  @override
  String get tamponUnit => 'mL / tampon';

  @override
  String get padLiner => 'Günlük ped';

  @override
  String get padDay => 'Gündüz';

  @override
  String get padNight => 'Gece';

  @override
  String get padPants => 'Regl külotu';

  @override
  String get tamponMini => 'Mini';

  @override
  String get tamponRegular => 'Normal';

  @override
  String get tamponLarge => 'Büyük';

  @override
  String get tamponSuper => 'Süper';

  @override
  String get pad => 'Hijyenik ped';

  @override
  String get tampon => 'Tampon';

  @override
  String bleedingVolume(Object volume) {
    return 'Miktar $volume';
  }

  @override
  String get volumeLow => 'Az';

  @override
  String get volumeMedium => 'Orta';

  @override
  String get volumeHigh => 'Çok';

  @override
  String get preview => 'Önizleme';

  @override
  String get done => 'Bitti';

  @override
  String get submitFeedback => 'Geri bildirim gönder';

  @override
  String get deleteAccount => 'Hesabı sil';

  @override
  String get deleteAccountDescription =>
      'Hesabını silmek seni hemen oturumdan çıkarır. Aynı e-postayla yeniden kaydolmak yeni bir hesap oluşturur ve mevcut verileri geri getirmez.';

  @override
  String get confirmCurrentEmail =>
      'Silmeyi onaylamak için mevcut e-posta adresini gir:';

  @override
  String get confirmEmail => 'E-postayı onayla';

  @override
  String get deletingAccountState =>
      'Hesap siliniyor ve mevcut oturum temizleniyor...';

  @override
  String get cancel => 'İptal';

  @override
  String get deleting => 'Siliniyor...';

  @override
  String get confirmDelete => 'Silmeyi onayla';

  @override
  String get confirmDeleteEmailError =>
      'Silmeyi onaylamak için giriş yapılmış e-posta adresini gir';

  @override
  String get accountDeleted =>
      'Hesap silindi. Yeniden kaydolmak yeni bir hesap oluşturur.';

  @override
  String get guestBanner =>
      'Misafir modu: ansiklopedi içeriği açık, ancak kayıt ve analiz için giriş yapman gerekir.';

  @override
  String get goToLogin => 'Giriş yap';

  @override
  String get continueAfterLogin => 'Giriş yaptıktan sonra devam et';

  @override
  String get loginRequired => 'Bu özelliği kullanmak için giriş yap.';

  @override
  String get loginBenefitDescription =>
      'Günlük kayıtlarını saklamak, analizleri görmek ve verilerini cihazlar arasında senkronize etmek için giriş yap.';

  @override
  String get loginBenefitRecords => 'Kayıtların güvende kalır';

  @override
  String get loginBenefitAnalysis => 'Döngü analizi otomatik oluşturulur';

  @override
  String get loginBenefitSync => 'Cihazlar arasında senkronizasyon';

  @override
  String get browseFirst => 'Önce göz at';

  @override
  String get language => 'Dil';

  @override
  String get languageSystem => 'Sistem';

  @override
  String get languageZh => 'Çince';

  @override
  String get languageEn => 'English';

  @override
  String get apiBaseUrl => 'API temel URL\'si';

  @override
  String get copyTokenHint =>
      'Flutter istemcisi Bearer token kimlik doğrulaması kullanır ve çerezlere bağlı değildir.';

  @override
  String get loggedOut => 'Çıkış yapıldı';

  @override
  String get onboardingTitle => 'Başlangıç anketi';

  @override
  String get onboardingSubtitle =>
      'Depoda eksiksiz anket API\'leri zaten mevcut. Flutter önce bir yer tutucu sayfa sunar, ardından Taro akışını takip edebilir.';

  @override
  String get goToHome => 'Ana sayfaya git';

  @override
  String get unknown => 'Belirtilmedi';

  @override
  String get authenticated => 'Giriş yapıldı';

  @override
  String get notAuthenticated => 'Giriş yapılmadı';

  @override
  String get useTampon => 'Tampon modülünü etkinleştir';

  @override
  String get refresh => 'Yenile';

  @override
  String get loading => 'Yükleniyor...';

  @override
  String get retry => 'Tekrar dene';

  @override
  String get guestGateTitle => 'Giriş gerekli';

  @override
  String get guestGateDescription =>
      'Ansiklopedi içeriği herkese açık. Kayıt, analiz ve ayarlar için giriş gerekir.';

  @override
  String get backToEncyclopedia => 'Ansiklopediye dön';

  @override
  String get feedbackTitle => 'Geri bildirim';

  @override
  String get feedbackType => 'Sorun türü';

  @override
  String get feedbackBug => 'Hata';

  @override
  String get feedbackExperience => 'Kullanılabilirlik';

  @override
  String get feedbackFeature => 'Özellik önerisi';

  @override
  String get feedbackContent => 'İçerik';

  @override
  String get feedbackOther => 'Diğer';

  @override
  String get feedbackSubmitted => 'Gönderildi';

  @override
  String get feedbackDraftRestored => 'Önceki taslak geri yüklendi';

  @override
  String get feedbackDraftHint => 'Taslak otomatik kaydedilir';

  @override
  String feedbackDraftSaved(Object time) {
    return 'Taslak kaydedildi $time';
  }

  @override
  String get feedbackDescription => 'Açıklama';

  @override
  String get feedbackDescriptionHint =>
      'Ne yaptığını, ne beklediğini ve ne gördüğünü anlat';

  @override
  String get feedbackSpecificHint =>
      'Ayrıntılar sorunu incelememize yardımcı olur';

  @override
  String get feedbackMinimumHint => 'En az 5 karakter gir';

  @override
  String get feedbackContact => 'İletişim (isteğe bağlı)';

  @override
  String get feedbackContactHint => 'E-posta / WhatsApp / telefon';

  @override
  String get submitting => 'Gönderiliyor...';

  @override
  String get cycleDetail => 'Döngü ayrıntıları';

  @override
  String get cycleShareCopied => 'Döngü paylaşım bağlantısı kopyalandı';

  @override
  String get cycleSummaryCopied => 'Döngü özeti kopyalandı';

  @override
  String get copyCycleSummary => 'Döngü özetini kopyala';

  @override
  String get explanationLinkCopied => 'Açıklama bağlantısı kopyalandı';

  @override
  String get dailyDetails => 'Günlük ayrıntılar';

  @override
  String get noBleedingDays => 'Bu döngü için kaydedilmiş kanama günü yok.';

  @override
  String get productSettlement => 'Ürün özeti';

  @override
  String get cycleLoadFailed => 'Döngü ayrıntıları yüklenemedi';

  @override
  String daysAndVolume(Object days, Object volume) {
    return '$days gün · ${volume}mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'Renk $color · pıhtı $clot · belirtiler $symptoms';
  }

  @override
  String get notRecorded => 'Kaydedilmedi';

  @override
  String get level => 'Düzey';

  @override
  String get distribution => 'Dağılım';

  @override
  String get color => 'Renk';

  @override
  String get clot => 'Pıhtı';

  @override
  String get distributionAbnormal => 'Dağılımda dikkat gerektiren durum';

  @override
  String get colorAbnormal => 'Renkte dikkat gerektiren durum';

  @override
  String get clotAbnormal => 'Pıhtıda dikkat gerektiren durum';

  @override
  String get trendStable => 'Genel eğilim sabit';

  @override
  String summaryHighlights(Object highlights) {
    return 'Öne çıkanlar: $highlights';
  }

  @override
  String get encyclopediaTitle => 'Ansiklopedi';

  @override
  String get encyclopediaSubtitle => 'Miktarı, riskleri ve değişimleri anla.';

  @override
  String get encyclopediaNote => 'SAĞLIK NOTU';

  @override
  String get encyclopediaHeroTitle => 'Adet kanaması miktarını netleştir';

  @override
  String get encyclopediaHeroBody =>
      'Adet miktarı anlaşılabilir ve tahmin edilebilir. Gerçek bir sağlık sinyalidir.';

  @override
  String get copiedLink => 'Bağlantı kopyalandı';

  @override
  String get collapse => 'Daralt';

  @override
  String get expand => 'Genişlet';

  @override
  String get keyPoints => 'Önemli noktalar';

  @override
  String get redFlags => 'Uyarı işaretleri';

  @override
  String get kbVitalTag => 'Takip';

  @override
  String get kbVitalTitle => 'Adet döngüsü bir yaşamsal bulgudur';

  @override
  String get kbVitalLead =>
      'Döngü zamanlaması, miktar, renk, ağrı ve kanama düzeninin hepsi birer sinyaldir.';

  @override
  String get kbVitalBody1 =>
      'Her adet dönemini aylık bir sağlık görüntüsü olarak düşün; böylece aşırı kanamayı, anemi riskini veya süregelen ağrıyı daha erken fark edersin.';

  @override
  String get kbVitalBody2 =>
      'Düzenli kayıtlar belirsiz şikâyetleri karşılaştırılabilir verilere dönüştürür ve bunları bir sağlık uzmanıyla konuşabilirsin.';

  @override
  String get kbVitalBullet1 =>
      'Değişimleri endişelenmeden, net görmek için takip et';

  @override
  String get kbVitalBullet2 =>
      'Örüntüler, tek bir olağan dışı günden daha önemlidir';

  @override
  String get kbVitalBullet3 =>
      'Net açıklamalar daha iyi kararlar almanı sağlar';

  @override
  String get kbNormalTag => 'Temel bilgiler';

  @override
  String get kbNormalTitle => 'Değişimleri fark etmek için olağan aralığı bil';

  @override
  String get kbNormalLead =>
      'Adet dönemi, sadece gelip gelmemesinden ibaret değildir.';

  @override
  String get kbNormalBody =>
      'Zamanlamayı, süreyi, miktarı, pıhtıları, rengi ve ağrıyı birlikte değerlendir. Ani değişimler dikkat gerektirir.';

  @override
  String get kbNormalBullet1 =>
      '21-35 günlük döngüler yaygındır; önemli olan senin kendi düzenin';

  @override
  String get kbNormalBullet2 =>
      'Adet genellikle 3-7 gün sürer; 8 günden uzun süren kanama uzamış kabul edilir ve dikkat gerektirir';

  @override
  String get kbNormalBullet3 =>
      'Döngü başına 20-80mL yaygındır; çok daha fazlası risk işareti olabilir';

  @override
  String get kbNormalBullet4 =>
      'Sık büyük pıhtılar, halsizlik, baş dönmesi veya gece sızıntıları kaydetmeye değer';

  @override
  String get kbRiskTag => 'Risk';

  @override
  String get kbRiskTitle => 'Aşırı kanama kolayca gözden kaçabilir';

  @override
  String get kbRiskLead =>
      'Yoğun adet kanaması daha sağlıklı olduğunun işareti değildir ve göz ardı edilmemelidir.';

  @override
  String get kbRiskBody =>
      'Ürünleri sık değiştirmen gerekiyorsa, uykun veya işin aksıyorsa ya da halsizlik ve baş dönmesi oluyorsa dikkat et.';

  @override
  String get kbRiskFlag1 =>
      'Birkaç saat boyunca her saat bir ped veya tamponu tamamen doldurmak';

  @override
  String get kbRiskFlag2 =>
      'Gece ürün değiştirmek zorunda kalmak veya birden fazla ürünü birlikte kullanmak';

  @override
  String get kbRiskFlag3 => 'Günlük yaşamı aksatan, 7 günden uzun süren kanama';

  @override
  String get kbRiskFlag4 =>
      'Halsizlik, baş dönmesi, çarpıntı veya nefes darlığı';

  @override
  String get kbTrackTag => 'Kontrol listesi';

  @override
  String get kbTrackTitle => '6 faydalı boyutu takip et';

  @override
  String get kbTrackLead => 'Az ama düzenli kayıt yeterlidir.';

  @override
  String get kbTrackBody =>
      'Bu boyutlar eğilim analizini ve risk ipuçlarını destekler.';

  @override
  String get kbTrackBullet1 => 'Başlangıç tarihi, bitiş tarihi ve süre';

  @override
  String get kbTrackBullet2 => 'Günlük miktar veya ürün değiştirme sıklığı';

  @override
  String get kbTrackBullet3 => 'Renk ve pıhtılar';

  @override
  String get kbTrackBullet4 => 'Ağrı düzeyi ve ilaç kullanımı';

  @override
  String get kbTrackBullet5 => 'Adet dışı kanama';

  @override
  String get kbTrackBullet6 => 'Enerji ve uyku değişimleri';

  @override
  String get homeSubtitleActive =>
      'Her gün kaydet. Taslaklar otomatik kaydedilir.';

  @override
  String get firstDayGuide =>
      'Son başlangıç tarihine gidildi. Önce bu günü kaydet.';

  @override
  String get earliestDateReached => 'En erken tarihe ulaşıldı';

  @override
  String get todayReached => 'Zaten bugündesin';

  @override
  String deletedEvent(Object target) {
    return '$target silindi';
  }

  @override
  String get undo => 'Geri al';

  @override
  String get editEvent => 'Kaydı düzenle';

  @override
  String get padType => 'Ped türü';

  @override
  String get tamponModel => 'Tampon boyutu';

  @override
  String get clotType => 'Pıhtı türü';

  @override
  String get smallClot => 'Küçük pıhtı';

  @override
  String get largeClot => 'Büyük pıhtı';

  @override
  String get delete => 'Sil';

  @override
  String get saveChanges => 'Değişiklikleri kaydet';

  @override
  String get recordSaved => 'Kayıt kaydedildi';

  @override
  String get recordSaveFailedDraftKept =>
      'Gönderilemedi. Değişiklikler yerel taslağında duruyor.';

  @override
  String get recentDays => 'Son 14 gün';

  @override
  String get dateStripHint =>
      'Geçiş yapmak için bir tarihe dokun. Noktalar rengi, sayılar miktarı gösterir.';

  @override
  String get previousDay => 'Önceki gün';

  @override
  String get nextDay => 'Sonraki gün';

  @override
  String get today => 'Bugün';

  @override
  String get switching => 'Geçiliyor';

  @override
  String get todayLimit => 'Bugüne ulaşıldı';

  @override
  String get markColorAndClots => 'Renk ve pıhtıları işaretle';

  @override
  String get colorAndSymptoms => 'Renk ve belirtiler';

  @override
  String get addSmallClot => '+ Küçük pıhtı';

  @override
  String get addLargeClot => '+ Büyük pıhtı';

  @override
  String get recordedItems => 'Kaydedilen öğeler';

  @override
  String get todayRecords => 'Bugünün kayıtları';

  @override
  String get noRecordsToday => 'Bugün henüz kayıt yok.';

  @override
  String get saveRecord => 'Kaydı kaydet';

  @override
  String get synced => 'Senkronize edildi';

  @override
  String symptomEvent(Object name) {
    return 'Belirti · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'Ped · $type · ${volume}mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'Tampon · $model · ${volume}mL';
  }

  @override
  String quotedEvent(Object name) {
    return '\"$name\"';
  }

  @override
  String get symptom => 'Belirti';

  @override
  String get padRecord => 'Ped kaydı';

  @override
  String get tamponRecord => 'Tampon kaydı';

  @override
  String get colorPink => 'Pembe';

  @override
  String get colorRed => 'Kırmızı';

  @override
  String get colorRust => 'Pas kırmızısı';

  @override
  String get colorDark => 'Koyu kırmızı';

  @override
  String get colorBrown => 'Kahverengi';

  @override
  String get draftPending => 'Taslak gönderilmedi';

  @override
  String todayTotal(Object volume) {
    return 'Bugünün toplamı ${volume}mL';
  }

  @override
  String get realtimeVolumeHidden => 'Anlık miktar gizli';

  @override
  String get clotEstimate => 'Pıhtı tahmini';

  @override
  String get syncing => 'Senkronize ediliyor';

  @override
  String draftSavedAt(Object time) {
    return 'Taslak kaydedildi $time';
  }

  @override
  String syncedAt(Object time) {
    return 'Senkronize edildi $time';
  }

  @override
  String get cloudRecord => 'Bulut kaydı';

  @override
  String get quickInput => 'Hızlı ekle';

  @override
  String get additionalInput => 'Daha fazla ekle';

  @override
  String get precisionInputHint => 'Hassas bir mL değeri seçmek için sürükle.';

  @override
  String get quickInputHint => 'Hızlı eklemek için hazır bir değere dokun.';

  @override
  String addVolume(Object volume) {
    return '${volume}mL ekle';
  }

  @override
  String get tapToAdd => 'Eklemek için dokun';

  @override
  String get reviewBeforeSubmit => 'Göndermeden önce gözden geçir';

  @override
  String get submitAndStart => 'Gönder ve kayda başla';

  @override
  String completedProgress(Object current, Object total) {
    return 'Tamamlanan $current/$total';
  }

  @override
  String get previousQuestion => 'Önceki';

  @override
  String get skip => 'Atla';

  @override
  String get nextQuestion => 'Sonraki';

  @override
  String get submittingShort => 'Gönderiliyor';

  @override
  String get searchAndSelect => 'Ara ve seç';

  @override
  String get uncertain => 'Emin değilim';

  @override
  String get uncertainOrForgot => 'Emin değilim / hatırlamıyorum';

  @override
  String get preferNotToSay => 'Belirtmek istemiyorum';

  @override
  String get selectDate => 'Tarih seç';

  @override
  String get exactDate => 'Kesin tarih';

  @override
  String get yearMonthOnly => 'Yalnızca yıl ve ay';

  @override
  String get year => 'Yıl';

  @override
  String get month => 'Ay';

  @override
  String get analysisSubtitleActive =>
      'Riskleri ve döngü değişimlerini incele.';

  @override
  String loadFailedWithError(Object error) {
    return 'Yüklenemedi: $error';
  }

  @override
  String get priorityRisks => 'Öncelikli riskler';

  @override
  String get allCycles => 'Tüm döngüler';

  @override
  String get cycles => 'Döngüler';

  @override
  String get noCycles => 'Henüz analiz edilebilecek döngü yok.';

  @override
  String get moreCycles => 'Diğer döngüler';

  @override
  String get riskLinkCopied => 'Kaynak bağlantısı kopyalandı';

  @override
  String get sharing => 'Paylaşılıyor...';

  @override
  String get share => 'Paylaş';

  @override
  String get scoreUnit => 'puan';

  @override
  String get regularity => 'Düzenlilik';

  @override
  String get recentCycle => 'Son döngü';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · $days gün · ${volume}mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · $days gün aralık';
  }

  @override
  String get sourceAcogVital => 'ACOG: Yaşamsal bulgu olarak adet döngüsü';

  @override
  String get sourceMayoCycle => 'Mayo Clinic: Adet döngüsünün temelleri';

  @override
  String get sourceCdcHeavy => 'CDC: Yoğun adet kanaması';

  @override
  String get sourceNhsHeavy => 'NHS: Yoğun adet dönemleri';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic: Yoğun adet kanaması';

  @override
  String get sourceWhoEndometriosis => 'WHO: Endometriozis';

  @override
  String get ritualRecordSavedTitle => 'Kaydedildi';

  @override
  String get ritualRecordSavedBody =>
      'Bugünkü vücut verilerin güvenle kaydedildi.';

  @override
  String get ritualFirstRecordTitle => 'İlk kaydın';

  @override
  String get ritualFirstRecordBody =>
      'Vücut verilerin burada başlıyor. Devam et, örüntüler zamanla ortaya çıkacak.';

  @override
  String get ritualOnboardingTitle => 'Vücut profilin hazır';

  @override
  String get ritualOnboardingBody =>
      'Bundan sonra her kayıt kendini biraz daha iyi anlamana yardımcı olacak.';

  @override
  String get suggestEntry => 'Fikir öner';

  @override
  String get suggestBody =>
      'Bir şey yolunda gitmiyor mu, ya da olmasını istediğin bir özellik mi var? Ekip her mesajı okuyor.';

  @override
  String get suggestHint => 'Fikrini ya da karşılaştığın sorunu anlat…';

  @override
  String get suggestSend => 'Gönder';

  @override
  String get suggestThanks => 'Önerin ekibe ulaştı. Her birini okuyoruz.';

  @override
  String get suggestFailed => 'Gönderilemedi. Lütfen tekrar dene.';
}
