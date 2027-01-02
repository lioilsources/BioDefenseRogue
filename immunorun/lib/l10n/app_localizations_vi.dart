// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get menuSubtitle => 'Tế bào miễn dịch đấu với nhiễm trùng';

  @override
  String menuMemoryCells(String name, int count, int hp) {
    return '$name: $count  ·  +$hp HP tối đa';
  }

  @override
  String get menuStartRun => 'BẮT ĐẦU LƯỢT';

  @override
  String get menuBook => 'TỪ ĐIỂN';

  @override
  String get menuSoundOn => 'ÂM THANH: BẬT';

  @override
  String get menuSoundOff => 'ÂM THANH: TẮT';

  @override
  String get menuStatsOn => 'THỐNG KÊ: BẬT';

  @override
  String get menuStatsOff => 'THỐNG KÊ: TẮT';

  @override
  String get menuRate => 'ĐÁNH GIÁ TRÒ CHƠI';

  @override
  String get pauseTitle => 'TẠM DỪNG';

  @override
  String get pauseResume => 'TIẾP TỤC';

  @override
  String get pauseRestart => 'CHƠI LẠI LƯỢT';

  @override
  String get backToMenu => 'VỀ MENU';

  @override
  String get gameOverTitle => 'KẾT THÚC';

  @override
  String gameOverWaves(int count) {
    return 'Số đợt sống sót: $count';
  }

  @override
  String get gameOverInstant => 'Bạn gục ngay lập tức.';

  @override
  String get gameOverCause => 'CÁI GÌ ĐÃ HẠ TÔI?';

  @override
  String get gameOverRetry => 'THỬ LẠI';

  @override
  String get runWonTitle => 'ĐÃ CÓ MIỄN DỊCH';

  @override
  String get runWonSubtitle => 'Mầm bệnh bị tiêu diệt. Vật chủ đã sống sót.';

  @override
  String get runWonNewRun => 'LƯỢT MỚI';

  @override
  String metaCellsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count tế bào nhớ',
    );
    return '$_temp0';
  }

  @override
  String metaVaccinationHint(String enemy, String bonus) {
    return 'Lần sau: miễn dịch với $enemy ($bonus sát thương)';
  }

  @override
  String get roomChoiceTitle => 'CHỌN ĐƯỜNG';

  @override
  String get upgradeChoiceTitle => 'CHỌN CYTOKINE / THỤ THỂ';

  @override
  String get upgradeInfoTooltip => 'Đây là gì? (Từ điển)';

  @override
  String hudStartingIn(int secs) {
    return 'BẮT ĐẦU SAU $secs giây';
  }

  @override
  String hudWaveIn(int wave, int secs) {
    return 'ĐỢT $wave SAU $secs giây';
  }

  @override
  String hudWave(String wave) {
    return 'ĐỢT $wave';
  }

  @override
  String hudWaveCleared(int wave) {
    return 'ĐỢT $wave — ĐÃ DỌN SẠCH!';
  }

  @override
  String bookToastOne(String name) {
    return 'Trang mới trong sách: $name';
  }

  @override
  String bookToastMany(String name, int count) {
    return 'Trang mới trong sách: $name và thêm ($count)';
  }

  @override
  String get tutorialMove => 'Kéo ngón tay để bơi';

  @override
  String get tutorialDash => 'Vuốt nhanh để né';

  @override
  String get tutorialNova => 'Vẽ vòng tròn để bắn ra mọi hướng';

  @override
  String get tutorialGate => 'Sạch rồi! Theo mũi tên đến cổng';

  @override
  String shopBuy(String price) {
    return 'MUA VỚI GIÁ $price';
  }

  @override
  String get shopOnce => 'Mua một lần, không cần đăng ký.';

  @override
  String get shopRestore => 'KHÔI PHỤC GIAO DỊCH MUA';

  @override
  String get shopPassInfo =>
      'Một lần mua mở khóa nội dung trả phí trong mọi ứng dụng Ol1n có hỗ trợ Pass.';

  @override
  String get shopPending =>
      'Khoản thanh toán đang chờ phê duyệt. Nội dung sẽ mở khóa khi hoàn tất.';

  @override
  String get shopFailed => 'Giao dịch mua không thành công. Hãy thử lại.';

  @override
  String get shopNothing => 'Không có giao dịch mua nào để khôi phục.';

  @override
  String get shopLocked => 'Đã khóa';

  @override
  String get menuControls => 'ĐIỀU KHIỂN';

  @override
  String get tutorialCharge =>
      'Vuốt nhanh hai lần cùng hướng để xuyên qua kẻ địch';

  @override
  String get tutorialReturn => 'Vuốt tới rồi vuốt lui để đẩy kẻ địch ra';

  @override
  String get tutorialBurst => 'Vẽ vòng tròn để nổ quanh mình, tốn một ít máu';

  @override
  String get tutorialNet => 'Vuốt tới rồi vuốt lui để bắt kẻ địch vào lưới';

  @override
  String get controlsAuto => 'Bạn tự động tấn công khi kẻ địch ở gần.';

  @override
  String get controlsSupplies =>
      'Các chấm bên dưới là số lần né. Thanh xanh là năng lượng cho đòn đặc biệt.';
}
