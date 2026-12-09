// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'FlowSense';

  @override
  String get brandName => 'FlowSense';

  @override
  String get brandWordmark => 'FLOWSENSE';

  @override
  String get brandTagline =>
      'Đăng nhập bằng email, hoàn tất khảo sát và bắt đầu ghi chép hằng ngày.';

  @override
  String get connecting => 'Đang kết nối...';

  @override
  String get continueAction => 'Tiếp tục';

  @override
  String get login => 'Đăng nhập';

  @override
  String get logout => 'Đăng xuất';

  @override
  String get email => 'Email';

  @override
  String get emailPlaceholder => 'name@example.com';

  @override
  String get sendCode => 'Gửi mã';

  @override
  String get verificationCode => 'Mã xác minh';

  @override
  String get verifyAndLogin => 'Xác minh và đăng nhập';

  @override
  String get resendCode => 'Gửi lại';

  @override
  String get verifyEmail => 'Xác minh email';

  @override
  String get enterEmail => 'Nhập email';

  @override
  String get editEmail => 'Sửa';

  @override
  String get clearEmail => 'Xóa email';

  @override
  String get enterCode => 'Nhập mã xác minh';

  @override
  String get codePlaceholder => 'Nhập mã gồm 6 chữ số';

  @override
  String get pasteCode => 'Dán mã';

  @override
  String get resendAvailable => 'Bạn có thể gửi lại mã';

  @override
  String resendCountdown(int seconds) {
    return 'Gửi lại sau $seconds giây';
  }

  @override
  String get devCode => 'Mã xác minh môi trường phát triển';

  @override
  String get codeCopied => 'Đã sao chép mã xác minh';

  @override
  String get copyCode => 'Sao chép mã';

  @override
  String get fillAndLogin => 'Điền và đăng nhập';

  @override
  String get browseEncyclopedia => 'Xem bách khoa';

  @override
  String get codeResent => 'Đã gửi mã xác minh mới';

  @override
  String get clipboardCodeMissing => 'Bộ nhớ tạm không chứa mã gồm 6 chữ số';

  @override
  String get emailCodeLogin => 'Đăng nhập bằng mã email';

  @override
  String get codeSentDescription =>
      'Mã xác minh gồm 6 chữ số đã được gửi đến email của bạn.';

  @override
  String get verificationStep => 'Xác minh';

  @override
  String get sendCodeFailed => 'Không gửi được mã xác minh. Vui lòng thử lại.';

  @override
  String get invalidOrExpiredCode =>
      'Mã xác minh không hợp lệ hoặc đã hết hạn.';

  @override
  String get loginFailed => 'Không đăng nhập được. Vui lòng thử lại.';

  @override
  String get unexpectedError => 'Đã xảy ra lỗi. Vui lòng thử lại.';

  @override
  String get codeSentHint => 'Mã đã được gửi đến email này.';

  @override
  String get marketingHint => 'Chúng tôi không gửi email quảng cáo.';

  @override
  String get invalidEmail => 'Vui lòng nhập địa chỉ email hợp lệ.';

  @override
  String get invalidCode => 'Vui lòng nhập mã gồm 6 chữ số.';

  @override
  String get loadFailed => 'Không tải được. Vui lòng thử lại.';

  @override
  String get homeTab => 'Hằng ngày';

  @override
  String get analysisTab => 'Phân tích';

  @override
  String get encyclopediaTab => 'Bách khoa';

  @override
  String get settingsTab => 'Cài đặt';

  @override
  String get homeTitle => 'Ghi chép hằng ngày';

  @override
  String get homeSubtitle =>
      'Giữ bố cục thẻ nhẹ nhàng và nền dịu mắt từ ứng dụng Taro.';

  @override
  String get openOnboarding => 'Tiếp tục khảo sát';

  @override
  String get viewAnalysis => 'Xem phân tích';

  @override
  String get todaySummary => 'Hôm nay';

  @override
  String get signedInAs => 'Đang đăng nhập với';

  @override
  String get analysisTitle => 'Phân tích';

  @override
  String get analysisSubtitle =>
      'Dữ liệu được nhóm theo chu kỳ, kèm xu hướng và gợi ý rủi ro.';

  @override
  String get startAnalysis => 'Bắt đầu phân tích';

  @override
  String get healthScore => 'Điểm sức khỏe';

  @override
  String get cycleCount => 'Số chu kỳ';

  @override
  String get trend => 'Xu hướng';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get settingsSubtitle =>
      'Tài khoản, quyền riêng tư và tùy chọn ghi chép.';

  @override
  String get signedInAccount => 'Tài khoản đã đăng nhập';

  @override
  String get accountSection => 'Tài khoản';

  @override
  String get privacyLanguageSection => 'Quyền riêng tư và ngôn ngữ';

  @override
  String get recordDisplaySection => 'Hiển thị ghi chép';

  @override
  String get supportFeedbackSection => 'Hỗ trợ và góp ý';

  @override
  String get nickname => 'Biệt danh';

  @override
  String get nicknameSaved => 'Đã lưu biệt danh';

  @override
  String get saving => 'Đang lưu...';

  @override
  String get saveNickname => 'Lưu biệt danh';

  @override
  String get tamponHabit => 'Tôi dùng tampon';

  @override
  String get tamponHabitHint =>
      'Đồng bộ với tài khoản và quyết định có hiển thị mục tampon trên trang chủ hay không';

  @override
  String get showTamponRecords => 'Hiển thị ghi chép tampon';

  @override
  String get hideTamponRecords => 'Ẩn ghi chép tampon';

  @override
  String researchConsent(Object status) {
    return 'Đồng ý tham gia nghiên cứu: $status';
  }

  @override
  String researchConsentStatus(Object status) {
    return 'Trạng thái đồng ý tham gia nghiên cứu: $status';
  }

  @override
  String get consentAgreed => 'Đã đồng ý';

  @override
  String get consentDeclined => 'Không đồng ý';

  @override
  String get consentNotSet => 'Chưa thiết lập';

  @override
  String get consentUnavailable => 'Không khả dụng';

  @override
  String get editResearchConsent => 'Sửa lựa chọn tham gia nghiên cứu';

  @override
  String get savingPreferences => 'Đang lưu tùy chọn...';

  @override
  String get preferencesSaveFailed =>
      'Không lưu được. Đã khôi phục cài đặt trước đó.';

  @override
  String get displaySettingsSaved => 'Đã lưu cài đặt hiển thị';

  @override
  String get inputModeSaved => 'Đã lưu cách nhập';

  @override
  String get showPadModule => 'Hiển thị mục băng vệ sinh';

  @override
  String get showPadModuleHint =>
      'Chỉ ảnh hưởng đến hiển thị trên trang chủ, không ảnh hưởng đến dữ liệu đã lưu';

  @override
  String get showRealtimeBleeding => 'Hiển thị lượng máu theo thời gian thực';

  @override
  String get showRealtimeBleedingHint =>
      'Chỉ ẩn phần tổng hợp, không ảnh hưởng đến ghi chép hay phân tích';

  @override
  String get inputMode => 'Chế độ nhập';

  @override
  String get inputModeHint =>
      'Chế độ chính xác dùng thanh trượt để điều chỉnh lượng máu. Chế độ nhanh dùng nút chạm để thêm.';

  @override
  String get padPrecisionMode => 'Chế độ chính xác cho băng vệ sinh';

  @override
  String get tamponPrecisionMode => 'Chế độ chính xác cho tampon';

  @override
  String get dragSliderInput => 'Kéo thanh trượt để ghi';

  @override
  String get quickButtonInput => 'Chạm nút để thêm nhanh';

  @override
  String get padPrecisionPreview =>
      'Xem trước chế độ chính xác cho băng vệ sinh';

  @override
  String get tamponPrecisionPreview => 'Xem trước chế độ chính xác cho tampon';

  @override
  String get previewSpecifications => 'Xem trước kích cỡ và lượng máu';

  @override
  String get previewTamponHeight => 'Xem trước loại tampon và mức thấm';

  @override
  String get previewEnabledEffect => 'Xem trước khi bật chế độ';

  @override
  String get padPreviewTitle => 'Băng vệ sinh · Xem trước chế độ chính xác';

  @override
  String get tamponPreviewTitle => 'Tampon · Xem trước chế độ chính xác';

  @override
  String get precisionEnabledCaption =>
      'Đã bật nhập chính xác. Trang chủ dùng cùng kích cỡ và thanh trượt.';

  @override
  String get tamponPrecisionEnabledCaption =>
      'Đã bật nhập chính xác. Mức thấm thay đổi theo lượng máu.';

  @override
  String get quickModeCaption =>
      'Đang dùng chế độ nhanh. Bật chế độ chính xác để nhập bằng thanh trượt trên trang chủ.';

  @override
  String get padUnit => 'mL / miếng';

  @override
  String get tamponUnit => 'mL / chiếc';

  @override
  String get padLiner => 'Băng hằng ngày';

  @override
  String get padDay => 'Ban ngày';

  @override
  String get padNight => 'Ban đêm';

  @override
  String get padPants => 'Quần lót nguyệt san';

  @override
  String get tamponMini => 'Mini';

  @override
  String get tamponRegular => 'Thường';

  @override
  String get tamponLarge => 'Lớn';

  @override
  String get tamponSuper => 'Siêu thấm';

  @override
  String get pad => 'Băng vệ sinh';

  @override
  String get tampon => 'Tampon';

  @override
  String bleedingVolume(Object volume) {
    return 'Lượng máu $volume';
  }

  @override
  String get volumeLow => 'Ít';

  @override
  String get volumeMedium => 'Vừa';

  @override
  String get volumeHigh => 'Nhiều';

  @override
  String get preview => 'Xem trước';

  @override
  String get done => 'Xong';

  @override
  String get submitFeedback => 'Gửi góp ý';

  @override
  String get deleteAccount => 'Xóa tài khoản';

  @override
  String get deleteAccountDescription =>
      'Khi xóa tài khoản, bạn sẽ bị đăng xuất ngay. Nếu đăng ký lại bằng cùng email, hệ thống sẽ tạo tài khoản mới và không khôi phục dữ liệu hiện tại.';

  @override
  String get confirmCurrentEmail => 'Nhập email hiện tại để xác nhận xóa:';

  @override
  String get confirmEmail => 'Xác nhận email';

  @override
  String get deletingAccountState =>
      'Đang xóa tài khoản và xóa phiên đăng nhập hiện tại...';

  @override
  String get cancel => 'Hủy';

  @override
  String get deleting => 'Đang xóa...';

  @override
  String get confirmDelete => 'Xác nhận xóa';

  @override
  String get confirmDeleteEmailError =>
      'Nhập email đang đăng nhập để xác nhận xóa';

  @override
  String get accountDeleted =>
      'Đã xóa tài khoản. Đăng ký lại sẽ tạo tài khoản mới.';

  @override
  String get guestBanner =>
      'Chế độ khách: bạn có thể xem bách khoa, nhưng cần đăng nhập để ghi chép và phân tích.';

  @override
  String get goToLogin => 'Đăng nhập';

  @override
  String get continueAfterLogin => 'Tiếp tục sau khi đăng nhập';

  @override
  String get loginRequired => 'Vui lòng đăng nhập để dùng tính năng này.';

  @override
  String get loginBenefitDescription =>
      'Đăng nhập để lưu ghi chép hằng ngày, xem phân tích và đồng bộ dữ liệu giữa các thiết bị.';

  @override
  String get loginBenefitRecords => 'Lưu giữ ghi chép an toàn';

  @override
  String get loginBenefitAnalysis => 'Tự động phân tích chu kỳ';

  @override
  String get loginBenefitSync => 'Đồng bộ giữa các thiết bị';

  @override
  String get browseFirst => 'Xem trước đã';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get languageSystem => 'Theo hệ thống';

  @override
  String get languageZh => 'Tiếng Trung';

  @override
  String get languageEn => 'English';

  @override
  String get apiBaseUrl => 'URL gốc của API';

  @override
  String get copyTokenHint =>
      'Ứng dụng Flutter dùng xác thực Bearer token và không phụ thuộc vào cookie.';

  @override
  String get loggedOut => 'Đã đăng xuất';

  @override
  String get onboardingTitle => 'Khảo sát ban đầu';

  @override
  String get onboardingSubtitle =>
      'Kho mã đã có đầy đủ API khảo sát. Phía Flutter tạm giữ trang giữ chỗ, sau đó có thể hoàn thiện theo luồng Taro.';

  @override
  String get goToHome => 'Về trang chủ';

  @override
  String get unknown => 'Chưa thiết lập';

  @override
  String get authenticated => 'Đã đăng nhập';

  @override
  String get notAuthenticated => 'Chưa đăng nhập';

  @override
  String get useTampon => 'Bật mục tampon';

  @override
  String get refresh => 'Làm mới';

  @override
  String get loading => 'Đang tải...';

  @override
  String get retry => 'Thử lại';

  @override
  String get guestGateTitle => 'Cần đăng nhập';

  @override
  String get guestGateDescription =>
      'Nội dung bách khoa được công khai. Ghi chép, phân tích và cài đặt cần đăng nhập.';

  @override
  String get backToEncyclopedia => 'Quay lại bách khoa';

  @override
  String get feedbackTitle => 'Góp ý';

  @override
  String get feedbackType => 'Loại vấn đề';

  @override
  String get feedbackBug => 'Lỗi';

  @override
  String get feedbackExperience => 'Trải nghiệm sử dụng';

  @override
  String get feedbackFeature => 'Đề xuất tính năng';

  @override
  String get feedbackContent => 'Nội dung';

  @override
  String get feedbackOther => 'Khác';

  @override
  String get feedbackSubmitted => 'Đã gửi';

  @override
  String get feedbackDraftRestored => 'Đã khôi phục bản nháp trước';

  @override
  String get feedbackDraftHint => 'Bản nháp được lưu tự động';

  @override
  String feedbackDraftSaved(Object time) {
    return 'Đã lưu bản nháp $time';
  }

  @override
  String get feedbackDescription => 'Mô tả';

  @override
  String get feedbackDescriptionHint =>
      'Mô tả bạn đã làm gì, mong đợi điều gì và thực tế thấy gì';

  @override
  String get feedbackSpecificHint =>
      'Thông tin càng cụ thể, chúng tôi càng dễ tìm ra nguyên nhân';

  @override
  String get feedbackMinimumHint => 'Nhập ít nhất 5 ký tự';

  @override
  String get feedbackContact => 'Liên hệ (không bắt buộc)';

  @override
  String get feedbackContactHint => 'Email / Zalo / số điện thoại';

  @override
  String get submitting => 'Đang gửi...';

  @override
  String get cycleDetail => 'Chi tiết chu kỳ';

  @override
  String get cycleShareCopied => 'Đã sao chép đường dẫn chia sẻ chu kỳ';

  @override
  String get cycleSummaryCopied => 'Đã sao chép tóm tắt chu kỳ';

  @override
  String get copyCycleSummary => 'Sao chép tóm tắt chu kỳ';

  @override
  String get explanationLinkCopied => 'Đã sao chép liên kết giải thích';

  @override
  String get dailyDetails => 'Chi tiết theo ngày';

  @override
  String get noBleedingDays =>
      'Chu kỳ này chưa có ngày ra máu nào được ghi lại.';

  @override
  String get productSettlement => 'Tổng hợp sản phẩm';

  @override
  String get cycleLoadFailed => 'Không tải được chi tiết chu kỳ';

  @override
  String daysAndVolume(Object days, Object volume) {
    return '$days ngày · ${volume}mL';
  }

  @override
  String dayDetails(Object clot, Object color, Object symptoms) {
    return 'Màu $color · cục máu $clot · triệu chứng $symptoms';
  }

  @override
  String get notRecorded => 'Chưa ghi';

  @override
  String get level => 'Mức độ';

  @override
  String get distribution => 'Phân bố';

  @override
  String get color => 'Màu sắc';

  @override
  String get clot => 'Cục máu đông';

  @override
  String get distributionAbnormal => 'Phân bố cần chú ý';

  @override
  String get colorAbnormal => 'Màu sắc cần chú ý';

  @override
  String get clotAbnormal => 'Cục máu đông cần chú ý';

  @override
  String get trendStable => 'Xu hướng chung ổn định';

  @override
  String summaryHighlights(Object highlights) {
    return 'Điểm chính: $highlights';
  }

  @override
  String get encyclopediaTitle => 'Bách khoa';

  @override
  String get encyclopediaSubtitle =>
      'Hiểu về lượng máu kinh, rủi ro và các thay đổi.';

  @override
  String get encyclopediaNote => 'GHI CHÚ SỨC KHỎE';

  @override
  String get encyclopediaHeroTitle => 'Hiểu rõ lượng máu kinh';

  @override
  String get encyclopediaHeroBody =>
      'Lượng máu kinh có thể hiểu được và ước tính được. Đó là một tín hiệu sức khỏe thật sự.';

  @override
  String get copiedLink => 'Đã sao chép liên kết';

  @override
  String get collapse => 'Thu gọn';

  @override
  String get expand => 'Mở rộng';

  @override
  String get keyPoints => 'Điểm chính';

  @override
  String get redFlags => 'Dấu hiệu cảnh báo';

  @override
  String get kbVitalTag => 'Theo dõi';

  @override
  String get kbVitalTitle => 'Kinh nguyệt là một dấu hiệu sinh tồn';

  @override
  String get kbVitalLead =>
      'Thời điểm chu kỳ, lượng máu, màu sắc, cơn đau và kiểu ra máu đều là tín hiệu của cơ thể.';

  @override
  String get kbVitalBody1 =>
      'Hãy xem mỗi kỳ kinh là một lần chụp nhanh sức khỏe hằng tháng để sớm nhận ra tình trạng ra máu nhiều, nguy cơ thiếu máu hoặc đau kéo dài.';

  @override
  String get kbVitalBody2 =>
      'Ghi chép đều đặn giúp biến những triệu chứng mơ hồ thành dữ liệu có thể so sánh và trao đổi với bác sĩ.';

  @override
  String get kbVitalBullet1 =>
      'Ghi lại thay đổi để thấy rõ, mà không phải lo lắng';

  @override
  String get kbVitalBullet2 => 'Xu hướng quan trọng hơn một ngày bất thường';

  @override
  String get kbVitalBullet3 => 'Mô tả rõ ràng giúp đưa ra quyết định tốt hơn';

  @override
  String get kbNormalTag => 'Kiến thức cơ bản';

  @override
  String get kbNormalTitle => 'Biết khoảng thông thường để nhận ra thay đổi';

  @override
  String get kbNormalLead => 'Kỳ kinh không chỉ là chuyện có đến hay không.';

  @override
  String get kbNormalBody =>
      'Hãy xem xét cùng lúc thời điểm, số ngày, lượng máu, cục máu đông, màu sắc và cơn đau. Thay đổi đột ngột cần được chú ý.';

  @override
  String get kbNormalBullet1 =>
      'Chu kỳ 21-35 ngày là phổ biến; quy luật của riêng bạn mới quan trọng';

  @override
  String get kbNormalBullet2 =>
      'Kỳ kinh thường kéo dài 3-7 ngày; ra máu quá 8 ngày là kéo dài và cần chú ý';

  @override
  String get kbNormalBullet3 =>
      '20-80mL mỗi chu kỳ là phổ biến; nhiều hơn hẳn có thể là dấu hiệu rủi ro';

  @override
  String get kbNormalBullet4 =>
      'Thường xuyên có cục máu đông lớn, mệt mỏi, chóng mặt hoặc thấm ra ngoài ban đêm là điều đáng ghi lại';

  @override
  String get kbRiskTag => 'Rủi ro';

  @override
  String get kbRiskTitle => 'Ra máu kinh nhiều rất dễ bị bỏ qua';

  @override
  String get kbRiskLead =>
      'Ra nhiều không có nghĩa là cơ thể khỏe hơn, và không nên cố chịu đựng.';

  @override
  String get kbRiskBody =>
      'Hãy chú ý nếu bạn phải thay sản phẩm thường xuyên, giấc ngủ hoặc công việc bị ảnh hưởng, hoặc xuất hiện mệt mỏi, chóng mặt.';

  @override
  String get kbRiskFlag1 =>
      'Thấm đẫm một miếng băng vệ sinh hoặc tampon mỗi giờ, liên tục trong vài giờ';

  @override
  String get kbRiskFlag2 =>
      'Phải dậy thay sản phẩm ban đêm hoặc dùng kết hợp nhiều sản phẩm';

  @override
  String get kbRiskFlag3 => 'Ra máu quá 7 ngày và ảnh hưởng đến sinh hoạt';

  @override
  String get kbRiskFlag4 => 'Mệt mỏi, chóng mặt, tim đập nhanh hoặc khó thở';

  @override
  String get kbTrackTag => 'Danh sách';

  @override
  String get kbTrackTitle => 'Theo dõi 6 khía cạnh hữu ích';

  @override
  String get kbTrackLead => 'Chỉ cần một vài mục, ghi đều đặn là đủ.';

  @override
  String get kbTrackBody =>
      'Những khía cạnh này hỗ trợ phân tích xu hướng và gợi ý rủi ro.';

  @override
  String get kbTrackBullet1 => 'Ngày bắt đầu, ngày kết thúc và số ngày';

  @override
  String get kbTrackBullet2 => 'Lượng máu mỗi ngày hoặc tần suất thay sản phẩm';

  @override
  String get kbTrackBullet3 => 'Màu sắc và cục máu đông';

  @override
  String get kbTrackBullet4 => 'Mức độ đau và việc dùng thuốc';

  @override
  String get kbTrackBullet5 => 'Ra máu ngoài kỳ kinh';

  @override
  String get kbTrackBullet6 => 'Thay đổi về năng lượng và giấc ngủ';

  @override
  String get homeSubtitleActive =>
      'Ghi chép theo ngày. Bản nháp được lưu tự động.';

  @override
  String get firstDayGuide =>
      'Đã chuyển đến ngày bắt đầu gần nhất. Hãy ghi lại ngày này trước.';

  @override
  String get earliestDateReached => 'Đã đến ngày sớm nhất';

  @override
  String get todayReached => 'Đã là hôm nay';

  @override
  String deletedEvent(Object target) {
    return 'Đã xóa $target';
  }

  @override
  String get undo => 'Hoàn tác';

  @override
  String get editEvent => 'Sửa ghi chép';

  @override
  String get padType => 'Loại băng vệ sinh';

  @override
  String get tamponModel => 'Loại tampon';

  @override
  String get clotType => 'Loại cục máu đông';

  @override
  String get smallClot => 'Cục máu đông nhỏ';

  @override
  String get largeClot => 'Cục máu đông lớn';

  @override
  String get delete => 'Xóa';

  @override
  String get saveChanges => 'Lưu thay đổi';

  @override
  String get recordSaved => 'Đã lưu ghi chép';

  @override
  String get recordSaveFailedDraftKept =>
      'Không gửi được. Thay đổi vẫn được giữ trong bản nháp trên máy.';

  @override
  String get recentDays => '14 ngày gần đây';

  @override
  String get dateStripHint =>
      'Chạm vào ngày để chuyển. Chấm thể hiện màu sắc, số thể hiện lượng máu.';

  @override
  String get previousDay => 'Ngày trước';

  @override
  String get nextDay => 'Ngày sau';

  @override
  String get today => 'Hôm nay';

  @override
  String get switching => 'Đang chuyển';

  @override
  String get todayLimit => 'Đã đến hôm nay';

  @override
  String get markColorAndClots => 'Đánh dấu màu sắc và cục máu đông';

  @override
  String get colorAndSymptoms => 'Màu sắc và triệu chứng';

  @override
  String get addSmallClot => '+ Cục máu đông nhỏ';

  @override
  String get addLargeClot => '+ Cục máu đông lớn';

  @override
  String get recordedItems => 'Mục đã ghi';

  @override
  String get todayRecords => 'Ghi chép hôm nay';

  @override
  String get noRecordsToday => 'Hôm nay chưa có ghi chép nào.';

  @override
  String get saveRecord => 'Lưu ghi chép';

  @override
  String get synced => 'Đã đồng bộ';

  @override
  String symptomEvent(Object name) {
    return 'Triệu chứng · $name';
  }

  @override
  String padEvent(Object type, Object volume) {
    return 'Băng vệ sinh · $type · ${volume}mL';
  }

  @override
  String tamponEvent(Object model, Object volume) {
    return 'Tampon · $model · ${volume}mL';
  }

  @override
  String quotedEvent(Object name) {
    return '“$name”';
  }

  @override
  String get symptom => 'Triệu chứng';

  @override
  String get padRecord => 'Ghi chép băng vệ sinh';

  @override
  String get tamponRecord => 'Ghi chép tampon';

  @override
  String get colorPink => 'Hồng';

  @override
  String get colorRed => 'Đỏ';

  @override
  String get colorRust => 'Đỏ gỉ sắt';

  @override
  String get colorDark => 'Đỏ sẫm';

  @override
  String get colorBrown => 'Nâu';

  @override
  String get draftPending => 'Bản nháp chưa gửi';

  @override
  String todayTotal(Object volume) {
    return 'Tổng hôm nay ${volume}mL';
  }

  @override
  String get realtimeVolumeHidden => 'Đã ẩn lượng máu theo thời gian thực';

  @override
  String get clotEstimate => 'Ước tính cục máu đông';

  @override
  String get syncing => 'Đang đồng bộ';

  @override
  String draftSavedAt(Object time) {
    return 'Đã lưu bản nháp $time';
  }

  @override
  String syncedAt(Object time) {
    return 'Đã đồng bộ $time';
  }

  @override
  String get cloudRecord => 'Ghi chép trên đám mây';

  @override
  String get quickInput => 'Thêm nhanh';

  @override
  String get additionalInput => 'Thêm nữa';

  @override
  String get precisionInputHint => 'Kéo để chọn giá trị mL chính xác.';

  @override
  String get quickInputHint => 'Chạm vào giá trị có sẵn để thêm nhanh.';

  @override
  String addVolume(Object volume) {
    return 'Thêm ${volume}mL';
  }

  @override
  String get tapToAdd => 'Chạm để thêm';

  @override
  String get reviewBeforeSubmit => 'Kiểm tra trước khi gửi';

  @override
  String get submitAndStart => 'Gửi và bắt đầu ghi chép';

  @override
  String completedProgress(Object current, Object total) {
    return 'Đã hoàn thành $current/$total';
  }

  @override
  String get previousQuestion => 'Trước';

  @override
  String get skip => 'Bỏ qua';

  @override
  String get nextQuestion => 'Tiếp';

  @override
  String get submittingShort => 'Đang gửi';

  @override
  String get searchAndSelect => 'Tìm và chọn';

  @override
  String get uncertain => 'Không chắc';

  @override
  String get uncertainOrForgot => 'Không chắc / không nhớ';

  @override
  String get preferNotToSay => 'Không muốn trả lời';

  @override
  String get selectDate => 'Chọn ngày';

  @override
  String get exactDate => 'Ngày cụ thể';

  @override
  String get yearMonthOnly => 'Chỉ năm và tháng';

  @override
  String get year => 'Năm';

  @override
  String get month => 'Tháng';

  @override
  String get analysisSubtitleActive => 'Xem rủi ro và thay đổi của chu kỳ.';

  @override
  String loadFailedWithError(Object error) {
    return 'Không tải được: $error';
  }

  @override
  String get priorityRisks => 'Rủi ro cần ưu tiên';

  @override
  String get allCycles => 'Tất cả chu kỳ';

  @override
  String get cycles => 'Chu kỳ';

  @override
  String get noCycles => 'Chưa có chu kỳ nào để phân tích.';

  @override
  String get moreCycles => 'Thêm chu kỳ';

  @override
  String get riskLinkCopied => 'Đã sao chép liên kết tham khảo';

  @override
  String get sharing => 'Đang chia sẻ...';

  @override
  String get share => 'Chia sẻ';

  @override
  String get scoreUnit => 'điểm';

  @override
  String get regularity => 'Độ đều đặn';

  @override
  String get recentCycle => 'Chu kỳ gần nhất';

  @override
  String cycleTimelineItem(
    Object days,
    Object interval,
    Object start,
    Object volume,
  ) {
    return '$start · $days ngày · ${volume}mL$interval';
  }

  @override
  String cycleInterval(Object days) {
    return ' · cách $days ngày';
  }

  @override
  String get sourceAcogVital =>
      'ACOG: Chu kỳ kinh nguyệt là một dấu hiệu sinh tồn';

  @override
  String get sourceMayoCycle =>
      'Mayo Clinic: Kiến thức cơ bản về chu kỳ kinh nguyệt';

  @override
  String get sourceCdcHeavy => 'CDC: Ra máu kinh nhiều (cường kinh)';

  @override
  String get sourceNhsHeavy => 'NHS: Kinh nguyệt ra nhiều';

  @override
  String get sourceMayoHeavy => 'Mayo Clinic: Ra máu kinh nhiều (cường kinh)';

  @override
  String get sourceWhoEndometriosis => 'WHO: Lạc nội mạc tử cung';

  @override
  String get ritualRecordSavedTitle => 'Đã ghi lại';

  @override
  String get ritualRecordSavedBody =>
      'Dữ liệu cơ thể hôm nay đã được lưu an toàn.';

  @override
  String get ritualFirstRecordTitle => 'Ghi chép đầu tiên của bạn';

  @override
  String get ritualFirstRecordBody =>
      'Đây là khởi đầu cho dữ liệu cơ thể của bạn. Hãy tiếp tục, quy luật sẽ dần hiện ra.';

  @override
  String get ritualOnboardingTitle => 'Hồ sơ cơ thể của bạn đã sẵn sàng';

  @override
  String get ritualOnboardingBody =>
      'Từ đây, mỗi lần ghi chép sẽ giúp bạn hiểu bản thân hơn một chút.';

  @override
  String get suggestEntry => 'Góp ý cho nhà phát triển';

  @override
  String get suggestBody =>
      'Có điều gì chưa ổn, hay tính năng nào bạn mong có? Đội ngũ đọc từng tin nhắn.';

  @override
  String get suggestHint => 'Mô tả ý tưởng của bạn hoặc vấn đề bạn gặp phải…';

  @override
  String get suggestSend => 'Gửi';

  @override
  String get suggestThanks =>
      'Góp ý của bạn đã đến tay đội ngũ. Chúng mình đọc từng góp ý.';

  @override
  String get suggestFailed => 'Không gửi được. Vui lòng thử lại.';
}
