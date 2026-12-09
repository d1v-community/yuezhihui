// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline =>
      'Masuk dengan email, ikuti panduan awal, dan catat setiap hari.';

  @override
  String get connecting => 'Menghubungkan...';

  @override
  String get continueAction => 'Lanjutkan';

  @override
  String get login => 'Masuk';

  @override
  String get logout => 'Keluar';

  @override
  String get email => 'Email';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'Kirim kode';

  @override
  String get verificationCode => 'Kode verifikasi';

  @override
  String get verifyAndLogin => 'Verifikasi dan masuk';

  @override
  String get resendCode => 'Kirim ulang';

  @override
  String get verifyEmail => 'Verifikasi email';

  @override
  String get enterEmail => 'Masukkan email';

  @override
  String get editEmail => 'Ubah';

  @override
  String get clearEmail => 'Hapus email';

  @override
  String get enterCode => 'Masukkan kode verifikasi';

  @override
  String get codePlaceholder => 'Masukkan kode 6 digit';

  @override
  String get pasteCode => 'Tempel kode';

  @override
  String get resendAvailable => 'Kamu bisa mengirim ulang kode';

  @override
  String resendCountdown(int seconds) {
    return 'Kirim ulang dalam $seconds dtk';
  }

  @override
  String get devCode => 'Kode verifikasi pengembangan';

  @override
  String get codeCopied => 'Kode verifikasi disalin';

  @override
  String get copyCode => 'Salin kode';

  @override
  String get fillAndLogin => 'Isi dan masuk';

  @override
  String get browseEncyclopedia => 'Jelajahi ensiklopedia';

  @override
  String get codeResent => 'Kode verifikasi baru telah dikirim';

  @override
  String get clipboardCodeMissing => 'Papan klip tidak berisi kode 6 digit';

  @override
  String get emailCodeLogin => 'Masuk dengan kode email';

  @override
  String get codeSentDescription =>
      'Kode verifikasi 6 digit telah dikirim ke email kamu.';

  @override
  String get verificationStep => 'Verifikasi';

  @override
  String get sendCodeFailed =>
      'Gagal mengirim kode verifikasi. Silakan coba lagi.';

  @override
  String get invalidOrExpiredCode =>
      'Kode verifikasi tidak valid atau sudah kedaluwarsa.';

  @override
  String get loginFailed => 'Gagal masuk. Silakan coba lagi.';

  @override
  String get unexpectedError => 'Terjadi kesalahan. Silakan coba lagi.';

  @override
  String get codeSentHint => 'Kode telah dikirim ke email ini.';

  @override
  String get marketingHint => 'Kami tidak mengirim email promosi.';

  @override
  String get invalidEmail => 'Masukkan alamat email yang valid.';

  @override
  String get invalidCode => 'Masukkan kode 6 digit.';

  @override
  String get loadFailed => 'Gagal memuat. Silakan coba lagi.';

  @override
  String get homeTab => 'Harian';

  @override
  String get analysisTab => 'Analisis';

  @override
  String get encyclopediaTab => 'Ensiklopedia';

  @override
  String get settingsTab => 'Pengaturan';

  @override
  String get homeTitle => 'Catatan Harian';

  @override
  String get homeSubtitle =>
      'Mempertahankan tata letak kartu ringan dan latar lembut dari aplikasi Taro.';

  @override
  String get openOnboarding => 'Lanjutkan kuesioner';

  @override
  String get viewAnalysis => 'Lihat analisis';

  @override
  String get todaySummary => 'Hari ini';

  @override
  String get signedInAs => 'Masuk sebagai';

  @override
  String get analysisTitle => 'Analisis';

  @override
  String get analysisSubtitle =>
      'Catatan dikelompokkan menjadi siklus, lengkap dengan tren dan petunjuk risiko.';

  @override
  String get startAnalysis => 'Mulai analisis';

  @override
  String get healthScore => 'Skor kesehatan';

  @override
  String get cycleCount => 'Jumlah siklus';

  @override
  String get trend => 'Tren';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get settingsSubtitle => 'Akun, privasi, dan preferensi pencatatan.';

  @override
  String get signedInAccount => 'Akun yang masuk';

  @override
  String get accountSection => 'Akun';

  @override
  String get privacyLanguageSection => 'Privasi dan bahasa';

  @override
  String get recordDisplaySection => 'Tampilan catatan';

  @override
  String get supportFeedbackSection => 'Bantuan dan masukan';

  @override
  String get nickname => 'Nama panggilan';

  @override
  String get nicknameSaved => 'Nama panggilan disimpan';

  @override
  String get saving => 'Menyimpan...';

  @override
  String get saveNickname => 'Simpan nama panggilan';

  @override
  String get tamponHabit => 'Saya memakai tampon';

  @override
  String get tamponHabitHint =>
      'Disinkronkan ke akun dan menentukan apakah pencatatan tampon muncul di beranda';

  @override
  String get showTamponRecords => 'Tampilkan catatan tampon';

  @override
  String get hideTamponRecords => 'Sembunyikan catatan tampon';

  @override
  String researchConsent(Object status) {
    return 'Persetujuan riset: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'Status persetujuan riset: $status';
  }

  @override
  String get consentAgreed => 'Setuju';

  @override
  String get consentDeclined => 'Tidak setuju';

  @override
  String get consentNotSet => 'Belum diisi';

  @override
  String get consentUnavailable => 'Tidak tersedia';

  @override
  String get editResearchConsent => 'Ubah persetujuan riset';

  @override
  String get savingPreferences => 'Menyimpan preferensi...';

  @override
  String get preferencesSaveFailed =>
      'Gagal menyimpan. Pengaturan sebelumnya dipulihkan.';

  @override
  String get displaySettingsSaved => 'Pengaturan tampilan disimpan';

  @override
  String get inputModeSaved => 'Metode input disimpan';

  @override
  String get showPadModule => 'Tampilkan modul pembalut';

  @override
  String get showPadModuleHint =>
      'Hanya memengaruhi tampilan beranda, tidak memengaruhi catatan tersimpan';

  @override
  String get showRealtimeBleeding => 'Tampilkan volume darah real-time';

  @override
  String get showRealtimeBleedingHint =>
      'Hanya menyembunyikan ringkasan, tanpa memengaruhi catatan atau analisis';

  @override
  String get inputMode => 'Mode input';

  @override
  String get inputModeHint =>
      'Mode presisi memakai slider untuk mengatur volume darah. Mode cepat memakai tombol ketuk untuk menambah.';

  @override
  String get padPrecisionMode => 'Mode presisi pembalut';

  @override
  String get tamponPrecisionMode => 'Mode presisi tampon';

  @override
  String get dragSliderInput => 'Geser slider untuk mencatat';

  @override
  String get quickButtonInput => 'Ketuk tombol untuk menambah cepat';

  @override
  String get padPrecisionPreview => 'Pratinjau mode presisi pembalut';

  @override
  String get tamponPrecisionPreview => 'Pratinjau mode presisi tampon';

  @override
  String get previewSpecifications => 'Lihat ukuran dan pratinjau volume';

  @override
  String get previewTamponHeight => 'Lihat ukuran dan pratinjau tinggi serapan';

  @override
  String get previewEnabledEffect => 'Pratinjau mode yang diaktifkan';

  @override
  String get padPreviewTitle => 'Pembalut · Pratinjau mode presisi';

  @override
  String get tamponPreviewTitle => 'Tampon · Pratinjau mode presisi';

  @override
  String get precisionEnabledCaption =>
      'Input presisi aktif. Beranda memakai ukuran dan kontrol slider yang sama.';

  @override
  String get tamponPrecisionEnabledCaption =>
      'Input presisi aktif. Tinggi serapan berubah sesuai volume darah.';

  @override
  String get quickModeCaption =>
      'Mode cepat sedang aktif. Aktifkan mode presisi untuk memakai input slider di beranda.';

  @override
  String get padUnit => 'mL / pembalut';

  @override
  String get tamponUnit => 'mL / tampon';

  @override
  String get padLiner => 'Pantyliner';

  @override
  String get padDay => 'Siang';

  @override
  String get padNight => 'Malam';

  @override
  String get padPants => 'Celana menstruasi';

  @override
  String get tamponMini => 'Mini';

  @override
  String get tamponRegular => 'Reguler';

  @override
  String get tamponLarge => 'Besar';

  @override
  String get tamponSuper => 'Super';

  @override
  String get pad => 'Pembalut';

  @override
  String get tampon => 'Tampon';

  @override
  String bleedingVolume(Object volume) {
    return 'Volume $volume';
  }

  @override
  String get volumeLow => 'Sedikit';

  @override
  String get volumeMedium => 'Sedang';

  @override
  String get volumeHigh => 'Banyak';

  @override
  String get preview => 'Pratinjau';

  @override
  String get done => 'Selesai';

  @override
  String get submitFeedback => 'Kirim masukan';

  @override
  String get deleteAccount => 'Hapus akun';

  @override
  String get deleteAccountDescription =>
      'Menghapus akun akan langsung mengeluarkanmu. Mendaftar lagi dengan email yang sama akan membuat akun baru dan tidak memulihkan data saat ini.';

  @override
  String get confirmCurrentEmail =>
      'Masukkan email kamu saat ini untuk mengonfirmasi penghapusan:';

  @override
  String get confirmEmail => 'Konfirmasi email';

  @override
  String get deletingAccountState =>
      'Menghapus akun dan mengakhiri sesi saat ini...';

  @override
  String get cancel => 'Batal';

  @override
  String get deleting => 'Menghapus...';

  @override
  String get confirmDelete => 'Konfirmasi hapus';

  @override
  String get confirmDeleteEmailError =>
      'Masukkan email yang sedang masuk untuk mengonfirmasi penghapusan';

  @override
  String get accountDeleted =>
      'Akun dihapus. Mendaftar lagi akan membuat akun baru.';

  @override
  String get guestBanner =>
      'Mode tamu: ensiklopedia bisa dibaca, tetapi pencatatan dan analisis perlu masuk.';

  @override
  String get goToLogin => 'Masuk';

  @override
  String get continueAfterLogin => 'Lanjutkan setelah masuk';

  @override
  String get loginRequired => 'Masuk untuk memakai fitur ini.';

  @override
  String get loginBenefitDescription =>
      'Masuk untuk menyimpan catatan harian, melihat analisis, dan menyinkronkan data di berbagai perangkat.';

  @override
  String get loginBenefitRecords => 'Catatanmu tersimpan aman';

  @override
  String get loginBenefitAnalysis => 'Analisis siklus dibuat otomatis';

  @override
  String get loginBenefitSync => 'Sinkron di berbagai perangkat';

  @override
  String get browseFirst => 'Lihat-lihat dulu';

  @override
  String get language => 'Bahasa';

  @override
  String get languageSystem => 'Ikuti sistem';

  @override
  String get languageZh => 'Bahasa Tionghoa';

  @override
  String get languageEn => 'English';

  @override
  String get apiBaseUrl => 'URL dasar API';

  @override
  String get copyTokenHint =>
      'Klien Flutter memakai autentikasi Bearer token dan tidak bergantung pada cookie.';

  @override
  String get loggedOut => 'Sudah keluar';

  @override
  String get onboardingTitle => 'Kuesioner awal';

  @override
  String get onboardingSubtitle =>
      'Repositori sudah memiliki API kuesioner lengkap. Flutter menyediakan halaman sementara dulu, lalu dapat mengikuti alur Taro.';

  @override
  String get goToHome => 'Ke beranda';

  @override
  String get unknown => 'Belum diisi';

  @override
  String get authenticated => 'Sudah masuk';

  @override
  String get notAuthenticated => 'Belum masuk';

  @override
  String get useTampon => 'Aktifkan modul tampon';

  @override
  String get refresh => 'Muat ulang';

  @override
  String get loading => 'Memuat...';

  @override
  String get retry => 'Coba lagi';

  @override
  String get guestGateTitle => 'Perlu masuk';

  @override
  String get guestGateDescription =>
      'Ensiklopedia terbuka untuk umum. Pencatatan, analisis, dan pengaturan perlu masuk.';

  @override
  String get backToEncyclopedia => 'Kembali ke ensiklopedia';

  @override
  String get feedbackTitle => 'Masukan';

  @override
  String get feedbackType => 'Jenis masalah';

  @override
  String get feedbackBug => 'Bug';

  @override
  String get feedbackExperience => 'Kemudahan penggunaan';

  @override
  String get feedbackFeature => 'Usulan fitur';

  @override
  String get feedbackContent => 'Konten';

  @override
  String get feedbackOther => 'Lainnya';

  @override
  String get feedbackSubmitted => 'Terkirim';

  @override
  String get feedbackDraftRestored => 'Draf sebelumnya dipulihkan';

  @override
  String get feedbackDraftHint => 'Draf tersimpan otomatis';

  @override
  String feedbackDraftSaved(Object time) {
    return 'Draf disimpan $time';
  }

  @override
  String get feedbackDescription => 'Deskripsi';

  @override
  String get feedbackDescriptionHint =>
      'Jelaskan apa yang kamu lakukan, yang diharapkan, dan yang terjadi';

  @override
  String get feedbackSpecificHint =>
      'Detail yang spesifik membantu kami menelusurinya';

  @override
  String get feedbackMinimumHint => 'Tulis minimal 5 karakter';

  @override
  String get feedbackContact => 'Kontak (opsional)';

  @override
  String get feedbackContactHint => 'Email / WhatsApp / telepon';

  @override
  String get submitting => 'Mengirim...';

  @override
  String get cycleDetail => 'Detail siklus';

  @override
  String get cycleShareCopied => 'Tautan berbagi siklus disalin';

  @override
  String get cycleSummaryCopied => 'Ringkasan siklus disalin';

  @override
  String get copyCycleSummary => 'Salin ringkasan siklus';

  @override
  String get explanationLinkCopied => 'Tautan penjelasan disalin';

  @override
  String get dailyDetails => 'Detail harian';

  @override
  String get noBleedingDays =>
      'Belum ada hari perdarahan yang dicatat untuk siklus ini.';

  @override
  String get productSettlement => 'Ringkasan produk';

  @override
  String get cycleLoadFailed => 'Gagal memuat detail siklus';

  @override
  String daysAndVolume(Object days, Object volume) {
    return '$days hari · ${volume}mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'Warna $color · gumpalan $clot · gejala $symptoms';
  }

  @override
  String get notRecorded => 'Tidak dicatat';

  @override
  String get level => 'Tingkat';

  @override
  String get distribution => 'Sebaran';

  @override
  String get color => 'Warna';

  @override
  String get clot => 'Gumpalan';

  @override
  String get distributionAbnormal => 'Sebaran perlu diperhatikan';

  @override
  String get colorAbnormal => 'Warna perlu diperhatikan';

  @override
  String get clotAbnormal => 'Gumpalan perlu diperhatikan';

  @override
  String get trendStable => 'Tren keseluruhan stabil';

  @override
  String summaryHighlights(Object highlights) {
    return 'Sorotan: $highlights';
  }

  @override
  String get encyclopediaTitle => 'Ensiklopedia';

  @override
  String get encyclopediaSubtitle => 'Pahami volume, risiko, dan perubahan.';

  @override
  String get encyclopediaNote => 'CATATAN KESEHATAN';

  @override
  String get encyclopediaHeroTitle => 'Memahami volume haid dengan jelas';

  @override
  String get encyclopediaHeroBody =>
      'Volume haid bisa dipahami dan diperkirakan. Ini sinyal kesehatan yang nyata.';

  @override
  String get copiedLink => 'Tautan disalin';

  @override
  String get collapse => 'Tutup';

  @override
  String get expand => 'Buka';

  @override
  String get keyPoints => 'Poin penting';

  @override
  String get redFlags => 'Tanda bahaya';

  @override
  String get kbVitalTag => 'Pencatatan';

  @override
  String get kbVitalTitle => 'Menstruasi adalah tanda vital';

  @override
  String get kbVitalLead =>
      'Waktu siklus, volume, warna, nyeri, dan pola perdarahan semuanya membawa sinyal.';

  @override
  String get kbVitalBody1 =>
      'Anggap setiap haid sebagai potret kesehatan bulanan untuk mengenali perdarahan berlebih, risiko anemia, atau nyeri berkepanjangan lebih awal.';

  @override
  String get kbVitalBody2 =>
      'Catatan yang konsisten mengubah gejala samar menjadi data yang bisa dibandingkan dan didiskusikan dengan tenaga medis.';

  @override
  String get kbVitalBullet1 =>
      'Catat perubahan agar terlihat jelas, tanpa rasa cemas';

  @override
  String get kbVitalBullet2 =>
      'Pola lebih penting daripada satu hari yang tidak biasa';

  @override
  String get kbVitalBullet3 =>
      'Deskripsi yang jelas membantu keputusan yang lebih baik';

  @override
  String get kbNormalTag => 'Dasar';

  @override
  String get kbNormalTitle => 'Kenali rentang normal untuk melihat perubahan';

  @override
  String get kbNormalLead => 'Menstruasi bukan hanya soal datang atau tidak.';

  @override
  String get kbNormalBody =>
      'Perhatikan waktu, durasi, volume, gumpalan, warna, dan nyeri secara bersamaan. Perubahan mendadak perlu diperhatikan.';

  @override
  String get kbNormalBullet1 =>
      'Siklus 21-35 hari umum terjadi; pola pribadimu yang terpenting';

  @override
  String get kbNormalBullet2 =>
      'Haid biasanya berlangsung 3-7 hari; perdarahan lebih dari 8 hari tergolong memanjang dan perlu diperhatikan';

  @override
  String get kbNormalBullet3 =>
      '20-80mL per siklus umum terjadi; jauh lebih banyak bisa menandakan risiko';

  @override
  String get kbNormalBullet4 =>
      'Gumpalan besar yang sering, lelah, pusing, atau bocor di malam hari layak dicatat';

  @override
  String get kbRiskTag => 'Risiko';

  @override
  String get kbRiskTitle => 'Perdarahan berlebih mudah terabaikan';

  @override
  String get kbRiskLead =>
      'Haid yang banyak bukan tanda tubuh lebih sehat dan tidak boleh diabaikan.';

  @override
  String get kbRiskBody =>
      'Waspadai jika produk perlu sering diganti, tidur atau pekerjaan terganggu, atau muncul rasa lelah dan pusing.';

  @override
  String get kbRiskFlag1 =>
      'Pembalut atau tampon penuh setiap jam selama beberapa jam berturut-turut';

  @override
  String get kbRiskFlag2 =>
      'Harus mengganti produk di malam hari atau memakai beberapa produk sekaligus';

  @override
  String get kbRiskFlag3 =>
      'Perdarahan lebih dari 7 hari yang mengganggu aktivitas sehari-hari';

  @override
  String get kbRiskFlag4 => 'Lelah, pusing, jantung berdebar, atau sesak napas';

  @override
  String get kbTrackTag => 'Daftar periksa';

  @override
  String get kbTrackTitle => 'Catat 6 aspek yang bermanfaat';

  @override
  String get kbTrackLead => 'Sedikit catatan yang konsisten sudah cukup.';

  @override
  String get kbTrackBody =>
      'Aspek-aspek ini mendukung analisis tren dan petunjuk risiko.';

  @override
  String get kbTrackBullet1 => 'Tanggal mulai, tanggal selesai, dan durasi';

  @override
  String get kbTrackBullet2 => 'Volume harian atau frekuensi ganti produk';

  @override
  String get kbTrackBullet3 => 'Warna dan gumpalan';

  @override
  String get kbTrackBullet4 => 'Tingkat nyeri dan penggunaan obat';

  @override
  String get kbTrackBullet5 => 'Perdarahan di luar masa haid';

  @override
  String get kbTrackBullet6 => 'Perubahan energi dan tidur';

  @override
  String get homeSubtitleActive =>
      'Catat setiap hari. Draf tersimpan otomatis.';

  @override
  String get firstDayGuide =>
      'Langsung ke tanggal mulai terakhirmu. Catat hari ini terlebih dahulu.';

  @override
  String get earliestDateReached => 'Sudah di tanggal paling awal';

  @override
  String get todayReached => 'Sudah di hari ini';

  @override
  String deletedEvent(Object target) {
    return '$target dihapus';
  }

  @override
  String get undo => 'Urungkan';

  @override
  String get editEvent => 'Ubah catatan';

  @override
  String get padType => 'Jenis pembalut';

  @override
  String get tamponModel => 'Ukuran tampon';

  @override
  String get clotType => 'Jenis gumpalan';

  @override
  String get smallClot => 'Gumpalan kecil';

  @override
  String get largeClot => 'Gumpalan besar';

  @override
  String get delete => 'Hapus';

  @override
  String get saveChanges => 'Simpan perubahan';

  @override
  String get recordSaved => 'Catatan disimpan';

  @override
  String get recordSaveFailedDraftKept =>
      'Gagal mengirim. Perubahan tetap tersimpan di draf lokal.';

  @override
  String get recentDays => '14 hari terakhir';

  @override
  String get dateStripHint =>
      'Ketuk tanggal untuk berpindah. Titik menunjukkan warna; angka menunjukkan volume.';

  @override
  String get previousDay => 'Hari sebelumnya';

  @override
  String get nextDay => 'Hari berikutnya';

  @override
  String get today => 'Hari ini';

  @override
  String get switching => 'Berpindah';

  @override
  String get todayLimit => 'Sudah hari ini';

  @override
  String get markColorAndClots => 'Tandai warna dan gumpalan';

  @override
  String get colorAndSymptoms => 'Warna dan gejala';

  @override
  String get addSmallClot => '+ Gumpalan kecil';

  @override
  String get addLargeClot => '+ Gumpalan besar';

  @override
  String get recordedItems => 'Item tercatat';

  @override
  String get todayRecords => 'Catatan hari ini';

  @override
  String get noRecordsToday => 'Belum ada catatan hari ini.';

  @override
  String get saveRecord => 'Simpan catatan';

  @override
  String get synced => 'Tersinkron';

  @override
  String symptomEvent(Object name) {
    return 'Gejala · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'Pembalut · $type · ${volume}mL';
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
  String get symptom => 'Gejala';

  @override
  String get padRecord => 'Catatan pembalut';

  @override
  String get tamponRecord => 'Catatan tampon';

  @override
  String get colorPink => 'Merah muda';

  @override
  String get colorRed => 'Merah';

  @override
  String get colorRust => 'Merah karat';

  @override
  String get colorDark => 'Merah tua';

  @override
  String get colorBrown => 'Cokelat';

  @override
  String get draftPending => 'Draf belum dikirim';

  @override
  String todayTotal(Object volume) {
    return 'Total hari ini ${volume}mL';
  }

  @override
  String get realtimeVolumeHidden => 'Volume real-time disembunyikan';

  @override
  String get clotEstimate => 'Perkiraan gumpalan';

  @override
  String get syncing => 'Menyinkronkan';

  @override
  String draftSavedAt(Object time) {
    return 'Draf disimpan $time';
  }

  @override
  String syncedAt(Object time) {
    return 'Tersinkron $time';
  }

  @override
  String get cloudRecord => 'Catatan cloud';

  @override
  String get quickInput => 'Tambah cepat';

  @override
  String get additionalInput => 'Tambah lagi';

  @override
  String get precisionInputHint => 'Geser untuk memilih nilai mL yang tepat.';

  @override
  String get quickInputHint => 'Ketuk nilai preset untuk menambah cepat.';

  @override
  String addVolume(Object volume) {
    return 'Tambah ${volume}mL';
  }

  @override
  String get tapToAdd => 'Ketuk untuk menambah';

  @override
  String get reviewBeforeSubmit => 'Periksa sebelum mengirim';

  @override
  String get submitAndStart => 'Kirim dan mulai mencatat';

  @override
  String completedProgress(Object current, Object total) {
    return 'Selesai $current/$total';
  }

  @override
  String get previousQuestion => 'Sebelumnya';

  @override
  String get skip => 'Lewati';

  @override
  String get nextQuestion => 'Berikutnya';

  @override
  String get submittingShort => 'Mengirim';

  @override
  String get searchAndSelect => 'Cari dan pilih';

  @override
  String get uncertain => 'Tidak yakin';

  @override
  String get uncertainOrForgot => 'Tidak yakin / tidak ingat';

  @override
  String get preferNotToSay => 'Memilih tidak menjawab';

  @override
  String get selectDate => 'Pilih tanggal';

  @override
  String get exactDate => 'Tanggal pasti';

  @override
  String get yearMonthOnly => 'Tahun dan bulan saja';

  @override
  String get year => 'Tahun';

  @override
  String get month => 'Bulan';

  @override
  String get analysisSubtitleActive => 'Tinjau risiko dan perubahan siklus.';

  @override
  String loadFailedWithError(Object error) {
    return 'Gagal memuat: $error';
  }

  @override
  String get priorityRisks => 'Risiko utama';

  @override
  String get allCycles => 'Semua siklus';

  @override
  String get cycles => 'Siklus';

  @override
  String get noCycles => 'Belum ada siklus yang bisa dianalisis.';

  @override
  String get moreCycles => 'Siklus lainnya';

  @override
  String get riskLinkCopied => 'Tautan referensi disalin';

  @override
  String get sharing => 'Membagikan...';

  @override
  String get share => 'Bagikan';

  @override
  String get scoreUnit => 'poin';

  @override
  String get regularity => 'Keteraturan';

  @override
  String get recentCycle => 'Siklus terakhir';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · $days hari · ${volume}mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · jarak $days hari';
  }

  @override
  String get sourceAcogVital => 'ACOG: Siklus menstruasi sebagai tanda vital';

  @override
  String get sourceMayoCycle => 'Mayo Clinic: Dasar-dasar siklus menstruasi';

  @override
  String get sourceCdcHeavy => 'CDC: Perdarahan menstruasi berat';

  @override
  String get sourceNhsHeavy => 'NHS: Haid berat';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic: Perdarahan menstruasi berat';

  @override
  String get sourceWhoEndometriosis => 'WHO: Endometriosis';

  @override
  String get ritualRecordSavedTitle => 'Tercatat';

  @override
  String get ritualRecordSavedBody =>
      'Data tubuhmu hari ini tersimpan dengan aman.';

  @override
  String get ritualFirstRecordTitle => 'Catatan pertamamu';

  @override
  String get ritualFirstRecordBody =>
      'Di sinilah data tubuhmu dimulai. Teruskan, dan polanya akan mulai terlihat.';

  @override
  String get ritualOnboardingTitle => 'Profil tubuhmu sudah siap';

  @override
  String get ritualOnboardingBody =>
      'Mulai sekarang, setiap catatan membantumu lebih memahami diri sendiri.';

  @override
  String get suggestEntry => 'Usulkan ide';

  @override
  String get suggestBody =>
      'Ada yang terasa kurang pas, atau fitur yang kamu harapkan? Tim membaca setiap pesan.';

  @override
  String get suggestHint => 'Ceritakan idemu atau masalah yang kamu alami…';

  @override
  String get suggestSend => 'Kirim';

  @override
  String get suggestThanks =>
      'Saranmu sudah sampai ke tim. Kami membaca setiap saran.';

  @override
  String get suggestFailed => 'Gagal mengirim. Silakan coba lagi.';
}
