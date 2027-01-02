// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get menuSubtitle => '免疫細胞 vs. 感染症';

  @override
  String menuMemoryCells(String name, int count, int hp) {
    return '$name：$count  ·  最大HP +$hp';
  }

  @override
  String get menuStartRun => 'ラン開始';

  @override
  String get menuBook => '図鑑';

  @override
  String get menuSoundOn => 'サウンド：オン';

  @override
  String get menuSoundOff => 'サウンド：オフ';

  @override
  String get menuStatsOn => '統計：オン';

  @override
  String get menuStatsOff => '統計：オフ';

  @override
  String get menuRate => 'ゲームを評価';

  @override
  String get pauseTitle => 'ポーズ';

  @override
  String get pauseResume => 'つづける';

  @override
  String get pauseRestart => 'ランをやり直す';

  @override
  String get backToMenu => 'メニューへ戻る';

  @override
  String get gameOverTitle => 'ゲームオーバー';

  @override
  String gameOverWaves(int count) {
    return '生き延びたウェーブ：$count';
  }

  @override
  String get gameOverInstant => 'すぐにやられてしまった。';

  @override
  String get gameOverCause => '何にやられた？';

  @override
  String get gameOverRetry => 'もう一度';

  @override
  String get runWonTitle => '免疫を獲得';

  @override
  String get runWonSubtitle => '病原体を撃退。宿主は生き延びた。';

  @override
  String get runWonNewRun => '新しいラン';

  @override
  String metaCellsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '記憶細胞 +$count',
    );
    return '$_temp0';
  }

  @override
  String metaVaccinationHint(String enemy, String bonus) {
    return '次回：免疫獲得 — $enemy（ダメージ $bonus）';
  }

  @override
  String get roomChoiceTitle => '道を選べ';

  @override
  String get upgradeChoiceTitle => 'サイトカイン／受容体を選べ';

  @override
  String get upgradeInfoTooltip => 'これは何？（図鑑）';

  @override
  String hudStartingIn(int secs) {
    return 'あと$secs秒で開始';
  }

  @override
  String hudWaveIn(int wave, int secs) {
    return 'ウェーブ$waveまであと$secs秒';
  }

  @override
  String hudWave(String wave) {
    return 'ウェーブ$wave';
  }

  @override
  String hudWaveCleared(int wave) {
    return 'ウェーブ$wave — クリア！';
  }

  @override
  String bookToastOne(String name) {
    return '本に新しいページ：$name';
  }

  @override
  String bookToastMany(String name, int count) {
    return '本に新しいページ：$nameほか（$count）';
  }

  @override
  String get tutorialMove => '指でなぞって泳ぐ';

  @override
  String get tutorialDash => 'すばやくはじいて回避';

  @override
  String get tutorialNova => '円を描いて全方向に攻撃';

  @override
  String get tutorialGate => 'クリア！矢印をたどってゲートへ';

  @override
  String shopBuy(String price) {
    return '$priceで購入';
  }

  @override
  String get shopOnce => '買い切りです。定期購入ではありません。';

  @override
  String get shopRestore => '購入を復元';

  @override
  String get shopPassInfo => '一度の購入で、Pass対応のすべてのOl1nアプリの有料コンテンツが使えます。';

  @override
  String get shopPending => '支払いは承認待ちです。完了するとコンテンツが解放されます。';

  @override
  String get shopFailed => '購入できませんでした。もう一度お試しください。';

  @override
  String get shopNothing => '復元できる購入はありません。';

  @override
  String get shopLocked => 'ロック中';

  @override
  String get menuControls => '操作方法';

  @override
  String get tutorialCharge => '同じ方向に2回はじいて敵を突き破る';

  @override
  String get tutorialReturn => '行って戻るようにはじいて敵を押しのける';

  @override
  String get tutorialBurst => '円を描くと体力を少し使って周囲を爆発';

  @override
  String get tutorialNet => '行って戻るようにはじいて敵を網で捕まえる';

  @override
  String get controlsAuto => '敵が近くにいると自動で攻撃します。';

  @override
  String get controlsSupplies => '下の点は回避できる回数。青いバーは特殊攻撃のエネルギーです。';
}
