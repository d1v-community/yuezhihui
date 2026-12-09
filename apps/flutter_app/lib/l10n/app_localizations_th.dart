// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline =>
      'ลงชื่อเข้าใช้ด้วยอีเมล ตั้งค่าเริ่มต้น และบันทึกประจำวัน';

  @override
  String get connecting => 'กำลังเชื่อมต่อ...';

  @override
  String get continueAction => 'ดำเนินการต่อ';

  @override
  String get login => 'ลงชื่อเข้าใช้';

  @override
  String get logout => 'ออกจากระบบ';

  @override
  String get email => 'อีเมล';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'ส่งรหัส';

  @override
  String get verificationCode => 'รหัสยืนยัน';

  @override
  String get verifyAndLogin => 'ยืนยันและลงชื่อเข้าใช้';

  @override
  String get resendCode => 'ส่งอีกครั้ง';

  @override
  String get verifyEmail => 'ยืนยันอีเมล';

  @override
  String get enterEmail => 'กรอกอีเมล';

  @override
  String get editEmail => 'แก้ไข';

  @override
  String get clearEmail => 'ล้างอีเมล';

  @override
  String get enterCode => 'กรอกรหัสยืนยัน';

  @override
  String get codePlaceholder => 'กรอกรหัส 6 หลัก';

  @override
  String get pasteCode => 'วางรหัส';

  @override
  String get resendAvailable => 'คุณสามารถส่งรหัสอีกครั้งได้แล้ว';

  @override
  String resendCountdown(int seconds) {
    return 'ส่งอีกครั้งได้ใน $seconds วินาที';
  }

  @override
  String get devCode => 'รหัสยืนยันสำหรับการพัฒนา';

  @override
  String get codeCopied => 'คัดลอกรหัสยืนยันแล้ว';

  @override
  String get copyCode => 'คัดลอกรหัส';

  @override
  String get fillAndLogin => 'กรอกและลงชื่อเข้าใช้';

  @override
  String get browseEncyclopedia => 'ดูสารานุกรม';

  @override
  String get codeResent => 'ส่งรหัสยืนยันใหม่แล้ว';

  @override
  String get clipboardCodeMissing => 'ไม่พบรหัส 6 หลักในคลิปบอร์ด';

  @override
  String get emailCodeLogin => 'ลงชื่อเข้าใช้ด้วยรหัสทางอีเมล';

  @override
  String get codeSentDescription => 'ส่งรหัสยืนยัน 6 หลักไปยังอีเมลของคุณแล้ว';

  @override
  String get verificationStep => 'ยืนยัน';

  @override
  String get sendCodeFailed => 'ไม่สามารถส่งรหัสยืนยันได้ โปรดลองอีกครั้ง';

  @override
  String get invalidOrExpiredCode => 'รหัสยืนยันไม่ถูกต้องหรือหมดอายุแล้ว';

  @override
  String get loginFailed => 'ไม่สามารถลงชื่อเข้าใช้ได้ โปรดลองอีกครั้ง';

  @override
  String get unexpectedError => 'เกิดข้อผิดพลาด โปรดลองอีกครั้ง';

  @override
  String get codeSentHint => 'ส่งรหัสไปยังอีเมลนี้แล้ว';

  @override
  String get marketingHint => 'เราไม่ส่งอีเมลการตลาด';

  @override
  String get invalidEmail => 'กรอกอีเมลที่ถูกต้อง';

  @override
  String get invalidCode => 'กรอกรหัส 6 หลัก';

  @override
  String get loadFailed => 'โหลดไม่สำเร็จ โปรดลองอีกครั้ง';

  @override
  String get homeTab => 'ประจำวัน';

  @override
  String get analysisTab => 'วิเคราะห์';

  @override
  String get encyclopediaTab => 'สารานุกรม';

  @override
  String get settingsTab => 'ตั้งค่า';

  @override
  String get homeTitle => 'บันทึกประจำวัน';

  @override
  String get homeSubtitle =>
      'คงเลย์เอาต์การ์ดสีอ่อนและพื้นหลังนุ่มนวลแบบเดียวกับแอป Taro';

  @override
  String get openOnboarding => 'ตั้งค่าเริ่มต้นต่อ';

  @override
  String get viewAnalysis => 'ดูการวิเคราะห์';

  @override
  String get todaySummary => 'วันนี้';

  @override
  String get signedInAs => 'ลงชื่อเข้าใช้ในชื่อ';

  @override
  String get analysisTitle => 'การวิเคราะห์';

  @override
  String get analysisSubtitle =>
      'จัดกลุ่มบันทึกตามรอบเดือน พร้อมแนวโน้มและสัญญาณความเสี่ยง';

  @override
  String get startAnalysis => 'เริ่มวิเคราะห์';

  @override
  String get healthScore => 'คะแนนสุขภาพ';

  @override
  String get cycleCount => 'จำนวนรอบเดือน';

  @override
  String get trend => 'แนวโน้ม';

  @override
  String get settingsTitle => 'การตั้งค่า';

  @override
  String get settingsSubtitle => 'บัญชี ความเป็นส่วนตัว และการตั้งค่าการบันทึก';

  @override
  String get signedInAccount => 'บัญชีที่ลงชื่อเข้าใช้';

  @override
  String get accountSection => 'บัญชี';

  @override
  String get privacyLanguageSection => 'ความเป็นส่วนตัวและภาษา';

  @override
  String get recordDisplaySection => 'การแสดงผลการบันทึก';

  @override
  String get supportFeedbackSection => 'ความช่วยเหลือและข้อเสนอแนะ';

  @override
  String get nickname => 'ชื่อเล่น';

  @override
  String get nicknameSaved => 'บันทึกชื่อเล่นแล้ว';

  @override
  String get saving => 'กำลังบันทึก...';

  @override
  String get saveNickname => 'บันทึกชื่อเล่น';

  @override
  String get tamponHabit => 'ฉันใช้ผ้าอนามัยแบบสอด';

  @override
  String get tamponHabitHint =>
      'ซิงค์กับบัญชีของคุณและกำหนดว่าจะแสดงการบันทึกผ้าอนามัยแบบสอดในหน้าหลักหรือไม่';

  @override
  String get showTamponRecords => 'แสดงการบันทึกผ้าอนามัยแบบสอด';

  @override
  String get hideTamponRecords => 'ซ่อนการบันทึกผ้าอนามัยแบบสอด';

  @override
  String researchConsent(Object status) {
    return 'ความยินยอมเพื่อการวิจัย: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'สถานะความยินยอมเพื่อการวิจัย: $status';
  }

  @override
  String get consentAgreed => 'ยินยอม';

  @override
  String get consentDeclined => 'ไม่ยินยอม';

  @override
  String get consentNotSet => 'ยังไม่ได้ตั้งค่า';

  @override
  String get consentUnavailable => 'ไม่พร้อมใช้งาน';

  @override
  String get editResearchConsent => 'แก้ไขความยินยอมเพื่อการวิจัย';

  @override
  String get savingPreferences => 'กำลังบันทึกการตั้งค่า...';

  @override
  String get preferencesSaveFailed =>
      'บันทึกไม่สำเร็จ คืนค่าการตั้งค่าเดิมแล้ว';

  @override
  String get displaySettingsSaved => 'บันทึกการตั้งค่าการแสดงผลแล้ว';

  @override
  String get inputModeSaved => 'บันทึกวิธีป้อนข้อมูลแล้ว';

  @override
  String get showPadModule => 'แสดงโมดูลผ้าอนามัยแบบแผ่น';

  @override
  String get showPadModuleHint =>
      'มีผลเฉพาะการแสดงผลในหน้าหลัก ไม่กระทบบันทึกที่บันทึกไว้';

  @override
  String get showRealtimeBleeding => 'แสดงปริมาณเลือดแบบเรียลไทม์';

  @override
  String get showRealtimeBleedingHint =>
      'ซ่อนเฉพาะสรุป ไม่กระทบบันทึกหรือการวิเคราะห์';

  @override
  String get inputMode => 'โหมดป้อนข้อมูล';

  @override
  String get inputModeHint =>
      'โหมดละเอียดใช้แถบเลื่อนกำหนดปริมาณเลือด โหมดด่วนใช้ปุ่มแตะเพื่อเพิ่ม';

  @override
  String get padPrecisionMode => 'โหมดละเอียดผ้าอนามัยแบบแผ่น';

  @override
  String get tamponPrecisionMode => 'โหมดละเอียดผ้าอนามัยแบบสอด';

  @override
  String get dragSliderInput => 'ลากแถบเลื่อนเพื่อบันทึก';

  @override
  String get quickButtonInput => 'แตะปุ่มเพื่อเพิ่มอย่างรวดเร็ว';

  @override
  String get padPrecisionPreview => 'ตัวอย่างโหมดละเอียดผ้าอนามัยแบบแผ่น';

  @override
  String get tamponPrecisionPreview => 'ตัวอย่างโหมดละเอียดผ้าอนามัยแบบสอด';

  @override
  String get previewSpecifications => 'ดูตัวอย่างขนาดและปริมาณ';

  @override
  String get previewTamponHeight => 'ดูตัวอย่างรุ่นและระดับการซึมซับ';

  @override
  String get previewEnabledEffect => 'ดูตัวอย่างโหมดที่เปิดใช้';

  @override
  String get padPreviewTitle => 'ผ้าอนามัยแบบแผ่น · ตัวอย่างโหมดละเอียด';

  @override
  String get tamponPreviewTitle => 'ผ้าอนามัยแบบสอด · ตัวอย่างโหมดละเอียด';

  @override
  String get precisionEnabledCaption =>
      'เปิดการป้อนแบบละเอียดแล้ว หน้าหลักใช้ขนาดและแถบเลื่อนแบบเดียวกัน';

  @override
  String get tamponPrecisionEnabledCaption =>
      'เปิดการป้อนแบบละเอียดแล้ว ระดับการซึมซับจะเปลี่ยนตามปริมาณเลือด';

  @override
  String get quickModeCaption =>
      'กำลังใช้โหมดด่วน เปิดโหมดละเอียดเพื่อใช้แถบเลื่อนในหน้าหลัก';

  @override
  String get padUnit => 'mL / แผ่น';

  @override
  String get tamponUnit => 'mL / ชิ้น';

  @override
  String get padLiner => 'แผ่นอนามัย';

  @override
  String get padDay => 'กลางวัน';

  @override
  String get padNight => 'กลางคืน';

  @override
  String get padPants => 'กางเกงในอนามัย';

  @override
  String get tamponMini => 'มินิ';

  @override
  String get tamponRegular => 'เรกูลาร์';

  @override
  String get tamponLarge => 'ลาร์จ';

  @override
  String get tamponSuper => 'ซูเปอร์';

  @override
  String get pad => 'ผ้าอนามัยแบบแผ่น';

  @override
  String get tampon => 'ผ้าอนามัยแบบสอด';

  @override
  String bleedingVolume(Object volume) {
    return 'ปริมาณ $volume';
  }

  @override
  String get volumeLow => 'น้อย';

  @override
  String get volumeMedium => 'ปานกลาง';

  @override
  String get volumeHigh => 'มาก';

  @override
  String get preview => 'ตัวอย่าง';

  @override
  String get done => 'เสร็จสิ้น';

  @override
  String get submitFeedback => 'ส่งข้อเสนอแนะ';

  @override
  String get deleteAccount => 'ลบบัญชี';

  @override
  String get deleteAccountDescription =>
      'การลบบัญชีจะออกจากระบบทันที หากลงทะเบียนใหม่ด้วยอีเมลเดิมจะเป็นบัญชีใหม่และไม่สามารถกู้คืนข้อมูลปัจจุบันได้';

  @override
  String get confirmCurrentEmail => 'กรอกอีเมลปัจจุบันเพื่อยืนยันการลบ:';

  @override
  String get confirmEmail => 'ยืนยันอีเมล';

  @override
  String get deletingAccountState => 'กำลังลบบัญชีและล้างเซสชันปัจจุบัน...';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get deleting => 'กำลังลบ...';

  @override
  String get confirmDelete => 'ยืนยันการลบ';

  @override
  String get confirmDeleteEmailError =>
      'กรอกอีเมลที่ลงชื่อเข้าใช้อยู่เพื่อยืนยันการลบ';

  @override
  String get accountDeleted => 'ลบบัญชีแล้ว การลงทะเบียนใหม่จะสร้างบัญชีใหม่';

  @override
  String get guestBanner =>
      'โหมดผู้เยี่ยมชม: ดูสารานุกรมได้ แต่การบันทึกและการวิเคราะห์ต้องลงชื่อเข้าใช้';

  @override
  String get goToLogin => 'ลงชื่อเข้าใช้';

  @override
  String get continueAfterLogin => 'ลงชื่อเข้าใช้เพื่อดำเนินการต่อ';

  @override
  String get loginRequired => 'ลงชื่อเข้าใช้เพื่อใช้ฟีเจอร์นี้';

  @override
  String get loginBenefitDescription =>
      'ลงชื่อเข้าใช้เพื่อบันทึกข้อมูลประจำวัน ดูการวิเคราะห์ และซิงค์ข้อมูลข้ามอุปกรณ์';

  @override
  String get loginBenefitRecords => 'เก็บบันทึกของคุณอย่างปลอดภัย';

  @override
  String get loginBenefitAnalysis => 'สร้างการวิเคราะห์รอบเดือนอัตโนมัติ';

  @override
  String get loginBenefitSync => 'ซิงค์ข้ามอุปกรณ์';

  @override
  String get browseFirst => 'ดูก่อน';

  @override
  String get language => 'ภาษา';

  @override
  String get languageSystem => 'ตามระบบ';

  @override
  String get languageZh => 'จีน';

  @override
  String get languageEn => 'อังกฤษ';

  @override
  String get apiBaseUrl => 'URL หลักของ API';

  @override
  String get copyTokenHint =>
      'ไคลเอนต์ Flutter ใช้การยืนยันตัวตนด้วย Bearer token และไม่พึ่งคุกกี้';

  @override
  String get loggedOut => 'ออกจากระบบแล้ว';

  @override
  String get onboardingTitle => 'ตั้งค่าเริ่มต้น';

  @override
  String get onboardingSubtitle =>
      'รีโพสิทอรีมี API สำหรับการตั้งค่าเริ่มต้นครบแล้ว Flutter จะใช้หน้าชั่วคราวก่อน แล้วจึงทำตามขั้นตอนของ Taro';

  @override
  String get goToHome => 'ไปหน้าหลัก';

  @override
  String get unknown => 'ยังไม่ได้ตั้งค่า';

  @override
  String get authenticated => 'ลงชื่อเข้าใช้แล้ว';

  @override
  String get notAuthenticated => 'ยังไม่ได้ลงชื่อเข้าใช้';

  @override
  String get useTampon => 'เปิดโมดูลผ้าอนามัยแบบสอด';

  @override
  String get refresh => 'รีเฟรช';

  @override
  String get loading => 'กำลังโหลด...';

  @override
  String get retry => 'ลองอีกครั้ง';

  @override
  String get guestGateTitle => 'ต้องลงชื่อเข้าใช้';

  @override
  String get guestGateDescription =>
      'สารานุกรมเปิดให้ทุกคนอ่านได้ การบันทึก การวิเคราะห์ และการตั้งค่าต้องลงชื่อเข้าใช้';

  @override
  String get backToEncyclopedia => 'กลับไปที่สารานุกรม';

  @override
  String get feedbackTitle => 'ข้อเสนอแนะ';

  @override
  String get feedbackType => 'ประเภทปัญหา';

  @override
  String get feedbackBug => 'ข้อบกพร่อง';

  @override
  String get feedbackExperience => 'การใช้งาน';

  @override
  String get feedbackFeature => 'ขอฟีเจอร์';

  @override
  String get feedbackContent => 'เนื้อหา';

  @override
  String get feedbackOther => 'อื่นๆ';

  @override
  String get feedbackSubmitted => 'ส่งแล้ว';

  @override
  String get feedbackDraftRestored => 'กู้คืนฉบับร่างก่อนหน้าแล้ว';

  @override
  String get feedbackDraftHint => 'บันทึกฉบับร่างอัตโนมัติ';

  @override
  String feedbackDraftSaved(Object time) {
    return 'บันทึกฉบับร่างแล้ว $time';
  }

  @override
  String get feedbackDescription => 'รายละเอียด';

  @override
  String get feedbackDescriptionHint =>
      'อธิบายสิ่งที่คุณทำ สิ่งที่คาดหวัง และสิ่งที่เกิดขึ้น';

  @override
  String get feedbackSpecificHint =>
      'รายละเอียดที่ชัดเจนช่วยให้เราตรวจสอบได้ง่ายขึ้น';

  @override
  String get feedbackMinimumHint => 'กรอกอย่างน้อย 5 ตัวอักษร';

  @override
  String get feedbackContact => 'ช่องทางติดต่อ (ไม่บังคับ)';

  @override
  String get feedbackContactHint => 'อีเมล / WeChat / โทรศัพท์';

  @override
  String get submitting => 'กำลังส่ง...';

  @override
  String get cycleDetail => 'รายละเอียดรอบเดือน';

  @override
  String get cycleShareCopied => 'คัดลอกเส้นทางการแชร์รอบเดือนแล้ว';

  @override
  String get cycleSummaryCopied => 'คัดลอกสรุปรอบเดือนแล้ว';

  @override
  String get copyCycleSummary => 'คัดลอกสรุปรอบเดือน';

  @override
  String get explanationLinkCopied => 'คัดลอกลิงก์คำอธิบายแล้ว';

  @override
  String get dailyDetails => 'รายละเอียดรายวัน';

  @override
  String get noBleedingDays => 'ไม่มีวันที่มีเลือดออกบันทึกไว้ในรอบเดือนนี้';

  @override
  String get productSettlement => 'สรุปการใช้ผลิตภัณฑ์';

  @override
  String get cycleLoadFailed => 'โหลดรายละเอียดรอบเดือนไม่สำเร็จ';

  @override
  String daysAndVolume(Object days, Object volume) {
    return '$days วัน · ${volume}mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'สี $color · ลิ่มเลือด $clot · อาการ $symptoms';
  }

  @override
  String get notRecorded => 'ไม่ได้บันทึก';

  @override
  String get level => 'ระดับ';

  @override
  String get distribution => 'การกระจาย';

  @override
  String get color => 'สี';

  @override
  String get clot => 'ลิ่มเลือด';

  @override
  String get distributionAbnormal => 'การกระจายผิดปกติ';

  @override
  String get colorAbnormal => 'สีผิดปกติ';

  @override
  String get clotAbnormal => 'ลิ่มเลือดผิดปกติ';

  @override
  String get trendStable => 'แนวโน้มโดยรวมคงที่';

  @override
  String summaryHighlights(Object highlights) {
    return 'ประเด็นสำคัญ: $highlights';
  }

  @override
  String get encyclopediaTitle => 'สารานุกรม';

  @override
  String get encyclopediaSubtitle =>
      'เข้าใจปริมาณ ความเสี่ยง และการเปลี่ยนแปลง';

  @override
  String get encyclopediaNote => 'บันทึกสุขภาพ';

  @override
  String get encyclopediaHeroTitle => 'ทำให้ปริมาณประจำเดือนชัดเจน';

  @override
  String get encyclopediaHeroBody =>
      'ปริมาณประจำเดือนทำความเข้าใจและประเมินได้ และเป็นสัญญาณสุขภาพที่แท้จริง';

  @override
  String get copiedLink => 'คัดลอกลิงก์แล้ว';

  @override
  String get collapse => 'ย่อ';

  @override
  String get expand => 'ขยาย';

  @override
  String get keyPoints => 'ประเด็นสำคัญ';

  @override
  String get redFlags => 'สัญญาณเตือน';

  @override
  String get kbVitalTag => 'การบันทึก';

  @override
  String get kbVitalTitle => 'ประจำเดือนคือสัญญาณชีพอย่างหนึ่ง';

  @override
  String get kbVitalLead =>
      'ช่วงเวลาของรอบ ปริมาณ สี อาการปวด และรูปแบบเลือดออก ล้วนบอกสัญญาณบางอย่าง';

  @override
  String get kbVitalBody1 =>
      'มองประจำเดือนแต่ละครั้งเป็นภาพรวมสุขภาพประจำเดือน เพื่อสังเกตเลือดออกมาก ความเสี่ยงโลหิตจาง หรืออาการปวดเรื้อรังได้เร็วขึ้น';

  @override
  String get kbVitalBody2 =>
      'การบันทึกสม่ำเสมอเปลี่ยนอาการที่คลุมเครือให้เป็นข้อมูลที่เปรียบเทียบได้ และนำไปปรึกษาแพทย์ได้';

  @override
  String get kbVitalBullet1 =>
      'บันทึกการเปลี่ยนแปลงเพื่อให้เห็นชัด โดยไม่ต้องกังวล';

  @override
  String get kbVitalBullet2 => 'รูปแบบสำคัญกว่าวันผิดปกติเพียงวันเดียว';

  @override
  String get kbVitalBullet3 => 'คำอธิบายที่ชัดเจนช่วยให้ตัดสินใจได้ดีขึ้น';

  @override
  String get kbNormalTag => 'พื้นฐาน';

  @override
  String get kbNormalTitle => 'รู้ช่วงปกติเพื่อสังเกตการเปลี่ยนแปลง';

  @override
  String get kbNormalLead => 'ประจำเดือนไม่ใช่แค่เรื่องมาหรือไม่มา';

  @override
  String get kbNormalBody =>
      'ดูช่วงเวลา ระยะเวลา ปริมาณ ลิ่มเลือด สี และอาการปวดไปพร้อมกัน การเปลี่ยนแปลงกะทันหันควรได้รับความสนใจ';

  @override
  String get kbNormalBullet1 =>
      'รอบเดือน 21-35 วันพบได้ทั่วไป รูปแบบของคุณเองสำคัญที่สุด';

  @override
  String get kbNormalBullet2 =>
      'ประจำเดือนมักมา 3-7 วัน หากเลือดออกนานเกิน 8 วันถือว่ามานานกว่าปกติและควรใส่ใจ';

  @override
  String get kbNormalBullet3 =>
      '20-80mL ต่อรอบพบได้ทั่วไป หากมากกว่านี้มากอาจเป็นสัญญาณความเสี่ยง';

  @override
  String get kbNormalBullet4 =>
      'ลิ่มเลือดใหญ่บ่อยๆ อ่อนเพลีย เวียนศีรษะ หรือเลอะตอนกลางคืน ควรบันทึกไว้';

  @override
  String get kbRiskTag => 'ความเสี่ยง';

  @override
  String get kbRiskTitle => 'เลือดออกมากมักถูกมองข้าม';

  @override
  String get kbRiskLead =>
      'ประจำเดือนมากไม่ได้แปลว่าสุขภาพดีกว่า และไม่ควรละเลย';

  @override
  String get kbRiskBody =>
      'ควรใส่ใจหากต้องเปลี่ยนผลิตภัณฑ์บ่อย การนอนหรือการทำงานถูกรบกวน หรือมีอาการอ่อนเพลียและเวียนศีรษะ';

  @override
  String get kbRiskFlag1 =>
      'เลือดซึมเต็มผ้าอนามัยแผ่นหรือแบบสอดทุกชั่วโมงติดต่อกันหลายชั่วโมง';

  @override
  String get kbRiskFlag2 =>
      'ต้องลุกเปลี่ยนตอนกลางคืนหรือใช้หลายผลิตภัณฑ์ร่วมกัน';

  @override
  String get kbRiskFlag3 => 'เลือดออกนานเกิน 7 วันจนรบกวนชีวิตประจำวัน';

  @override
  String get kbRiskFlag4 => 'อ่อนเพลีย เวียนศีรษะ ใจสั่น หรือหายใจไม่อิ่ม';

  @override
  String get kbTrackTag => 'เช็กลิสต์';

  @override
  String get kbTrackTitle => 'บันทึก 6 มิติที่มีประโยชน์';

  @override
  String get kbTrackLead => 'บันทึกเพียงเล็กน้อยแต่สม่ำเสมอก็เพียงพอ';

  @override
  String get kbTrackBody =>
      'มิติเหล่านี้ช่วยในการวิเคราะห์แนวโน้มและแจ้งเตือนความเสี่ยง';

  @override
  String get kbTrackBullet1 => 'วันเริ่ม วันสิ้นสุด และระยะเวลา';

  @override
  String get kbTrackBullet2 => 'ปริมาณรายวันหรือความถี่ในการเปลี่ยนผลิตภัณฑ์';

  @override
  String get kbTrackBullet3 => 'สีและลิ่มเลือด';

  @override
  String get kbTrackBullet4 => 'ระดับอาการปวดและการใช้ยา';

  @override
  String get kbTrackBullet5 => 'เลือดออกนอกช่วงประจำเดือน';

  @override
  String get kbTrackBullet6 => 'การเปลี่ยนแปลงของพลังงานและการนอน';

  @override
  String get homeSubtitleActive => 'บันทึกทุกวัน ฉบับร่างบันทึกอัตโนมัติ';

  @override
  String get firstDayGuide =>
      'ไปยังวันเริ่มต้นล่าสุดของคุณแล้ว บันทึกวันนี้ก่อน';

  @override
  String get earliestDateReached => 'ถึงวันที่เก่าที่สุดแล้ว';

  @override
  String get todayReached => 'อยู่ที่วันนี้แล้ว';

  @override
  String deletedEvent(Object target) {
    return 'ลบ $target แล้ว';
  }

  @override
  String get undo => 'เลิกทำ';

  @override
  String get editEvent => 'แก้ไขรายการ';

  @override
  String get padType => 'ประเภทผ้าอนามัย';

  @override
  String get tamponModel => 'รุ่นผ้าอนามัยแบบสอด';

  @override
  String get clotType => 'ประเภทลิ่มเลือด';

  @override
  String get smallClot => 'ลิ่มเลือดเล็ก';

  @override
  String get largeClot => 'ลิ่มเลือดใหญ่';

  @override
  String get delete => 'ลบ';

  @override
  String get saveChanges => 'บันทึกการเปลี่ยนแปลง';

  @override
  String get recordSaved => 'บันทึกแล้ว';

  @override
  String get recordSaveFailedDraftKept =>
      'ส่งไม่สำเร็จ การเปลี่ยนแปลงยังอยู่ในฉบับร่างบนเครื่อง';

  @override
  String get recentDays => '14 วันล่าสุด';

  @override
  String get dateStripHint => 'แตะวันที่เพื่อสลับ จุดแสดงสี ตัวเลขแสดงปริมาณ';

  @override
  String get previousDay => 'วันก่อนหน้า';

  @override
  String get nextDay => 'วันถัดไป';

  @override
  String get today => 'วันนี้';

  @override
  String get switching => 'กำลังสลับ';

  @override
  String get todayLimit => 'ถึงวันนี้แล้ว';

  @override
  String get markColorAndClots => 'ระบุสีและลิ่มเลือด';

  @override
  String get colorAndSymptoms => 'สีและอาการ';

  @override
  String get addSmallClot => '+ ลิ่มเลือดเล็ก';

  @override
  String get addLargeClot => '+ ลิ่มเลือดใหญ่';

  @override
  String get recordedItems => 'รายการที่บันทึก';

  @override
  String get todayRecords => 'บันทึกวันนี้';

  @override
  String get noRecordsToday => 'วันนี้ยังไม่มีบันทึก';

  @override
  String get saveRecord => 'บันทึก';

  @override
  String get synced => 'ซิงค์แล้ว';

  @override
  String symptomEvent(Object name) {
    return 'อาการ · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'ผ้าอนามัยแบบแผ่น · $type · ${volume}mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'ผ้าอนามัยแบบสอด · $model · ${volume}mL';
  }

  @override
  String quotedEvent(Object name) {
    return '\"$name\"';
  }

  @override
  String get symptom => 'อาการ';

  @override
  String get padRecord => 'บันทึกผ้าอนามัยแบบแผ่น';

  @override
  String get tamponRecord => 'บันทึกผ้าอนามัยแบบสอด';

  @override
  String get colorPink => 'ชมพู';

  @override
  String get colorRed => 'แดง';

  @override
  String get colorRust => 'แดงสนิม';

  @override
  String get colorDark => 'แดงเข้ม';

  @override
  String get colorBrown => 'น้ำตาล';

  @override
  String get draftPending => 'ฉบับร่างรอส่ง';

  @override
  String todayTotal(Object volume) {
    return 'รวมวันนี้ ${volume}mL';
  }

  @override
  String get realtimeVolumeHidden => 'ซ่อนปริมาณแบบเรียลไทม์';

  @override
  String get clotEstimate => 'ประมาณการลิ่มเลือด';

  @override
  String get syncing => 'กำลังซิงค์';

  @override
  String draftSavedAt(Object time) {
    return 'บันทึกฉบับร่างแล้ว $time';
  }

  @override
  String syncedAt(Object time) {
    return 'ซิงค์แล้ว $time';
  }

  @override
  String get cloudRecord => 'บันทึกบนคลาวด์';

  @override
  String get quickInput => 'เพิ่มด่วน';

  @override
  String get additionalInput => 'เพิ่มอีก';

  @override
  String get precisionInputHint => 'ลากเพื่อเลือกค่า mL อย่างละเอียด';

  @override
  String get quickInputHint => 'แตะค่าที่ตั้งไว้เพื่อเพิ่มอย่างรวดเร็ว';

  @override
  String addVolume(Object volume) {
    return 'เพิ่ม ${volume}mL';
  }

  @override
  String get tapToAdd => 'แตะเพื่อเพิ่ม';

  @override
  String get reviewBeforeSubmit => 'ตรวจสอบก่อนส่ง';

  @override
  String get submitAndStart => 'ส่งและเริ่มบันทึก';

  @override
  String completedProgress(Object current, Object total) {
    return 'เสร็จแล้ว $current/$total';
  }

  @override
  String get previousQuestion => 'ก่อนหน้า';

  @override
  String get skip => 'ข้าม';

  @override
  String get nextQuestion => 'ถัดไป';

  @override
  String get submittingShort => 'กำลังส่ง';

  @override
  String get searchAndSelect => 'ค้นหาและเลือก';

  @override
  String get uncertain => 'ไม่แน่ใจ';

  @override
  String get uncertainOrForgot => 'ไม่แน่ใจ / จำไม่ได้';

  @override
  String get preferNotToSay => 'ไม่ต้องการตอบ';

  @override
  String get selectDate => 'เลือกวันที่';

  @override
  String get exactDate => 'วันที่แน่นอน';

  @override
  String get yearMonthOnly => 'เฉพาะปีและเดือน';

  @override
  String get year => 'ปี';

  @override
  String get month => 'เดือน';

  @override
  String get analysisSubtitleActive =>
      'ดูความเสี่ยงและการเปลี่ยนแปลงของรอบเดือน';

  @override
  String loadFailedWithError(Object error) {
    return 'โหลดไม่สำเร็จ: $error';
  }

  @override
  String get priorityRisks => 'ความเสี่ยงที่ควรใส่ใจ';

  @override
  String get allCycles => 'รอบเดือนทั้งหมด';

  @override
  String get cycles => 'รอบเดือน';

  @override
  String get noCycles => 'ยังไม่มีรอบเดือนให้วิเคราะห์';

  @override
  String get moreCycles => 'รอบเดือนเพิ่มเติม';

  @override
  String get riskLinkCopied => 'คัดลอกลิงก์อ้างอิงแล้ว';

  @override
  String get sharing => 'กำลังแชร์...';

  @override
  String get share => 'แชร์';

  @override
  String get scoreUnit => 'คะแนน';

  @override
  String get regularity => 'ความสม่ำเสมอ';

  @override
  String get recentCycle => 'รอบล่าสุด';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · $days วัน · ${volume}mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · ห่าง $days วัน';
  }

  @override
  String get sourceAcogVital => 'ACOG: รอบเดือนในฐานะสัญญาณชีพ';

  @override
  String get sourceMayoCycle => 'Mayo Clinic: พื้นฐานเรื่องรอบเดือน';

  @override
  String get sourceCdcHeavy => 'CDC: ภาวะประจำเดือนมามาก';

  @override
  String get sourceNhsHeavy => 'NHS: ประจำเดือนมามาก';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic: ภาวะประจำเดือนมามาก';

  @override
  String get sourceWhoEndometriosis => 'WHO: เยื่อบุโพรงมดลูกเจริญผิดที่';

  @override
  String get ritualRecordSavedTitle => 'บันทึกแล้ว';

  @override
  String get ritualRecordSavedBody =>
      'ข้อมูลร่างกายของวันนี้ถูกบันทึกไว้อย่างปลอดภัย';

  @override
  String get ritualFirstRecordTitle => 'บันทึกแรกของคุณ';

  @override
  String get ritualFirstRecordBody =>
      'ข้อมูลร่างกายของคุณเริ่มต้นที่นี่ บันทึกต่อไป แล้วรูปแบบจะค่อยๆ ปรากฏ';

  @override
  String get ritualOnboardingTitle => 'โปรไฟล์ร่างกายของคุณพร้อมแล้ว';

  @override
  String get ritualOnboardingBody =>
      'นับจากนี้ ทุกการบันทึกจะช่วยให้คุณเข้าใจตัวเองมากขึ้นอีกนิด';

  @override
  String get suggestEntry => 'เสนอไอเดีย';

  @override
  String get suggestBody =>
      'มีอะไรที่ใช้แล้วไม่สะดวก หรืออยากให้มีฟีเจอร์ไหนเพิ่มไหม ทีมงานอ่านทุกข้อความ';

  @override
  String get suggestHint => 'เล่าไอเดียของคุณ หรือปัญหาที่เจอ…';

  @override
  String get suggestSend => 'ส่ง';

  @override
  String get suggestThanks => 'คำแนะนำของคุณถึงทีมแล้ว เราอ่านทุกข้อ';

  @override
  String get suggestFailed => 'ส่งไม่สำเร็จ โปรดลองอีกครั้ง';
}
