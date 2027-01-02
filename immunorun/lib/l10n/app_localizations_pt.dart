// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get menuSubtitle => 'Célula imunitária contra infeção';

  @override
  String menuMemoryCells(String name, int count, int hp) {
    return '$name: $count  ·  +$hp PV máx.';
  }

  @override
  String get menuStartRun => 'INICIAR PARTIDA';

  @override
  String get menuBook => 'LÉXICO';

  @override
  String get menuSoundOn => 'SOM: LIGADO';

  @override
  String get menuSoundOff => 'SOM: DESLIGADO';

  @override
  String get menuStatsOn => 'ESTATÍSTICAS: LIGADO';

  @override
  String get menuStatsOff => 'ESTATÍSTICAS: DESLIGADO';

  @override
  String get menuRate => 'AVALIAR O JOGO';

  @override
  String get pauseTitle => 'PAUSA';

  @override
  String get pauseResume => 'CONTINUAR';

  @override
  String get pauseRestart => 'RECOMEÇAR PARTIDA';

  @override
  String get backToMenu => 'VOLTAR AO MENU';

  @override
  String get gameOverTitle => 'FIM DO JOGO';

  @override
  String gameOverWaves(int count) {
    return 'Vagas superadas: $count';
  }

  @override
  String get gameOverInstant => 'Caíste logo.';

  @override
  String get gameOverCause => 'O QUE ME MATOU?';

  @override
  String get gameOverRetry => 'TENTAR OUTRA VEZ';

  @override
  String get runWonTitle => 'IMUNIDADE ALCANÇADA';

  @override
  String get runWonSubtitle =>
      'Agente patogénico destruído. O hospedeiro sobreviveu.';

  @override
  String get runWonNewRun => 'NOVA PARTIDA';

  @override
  String metaCellsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count células de memória',
      one: '+1 célula de memória',
    );
    return '$_temp0';
  }

  @override
  String metaVaccinationHint(String enemy, String bonus) {
    return 'Da próxima vez: imunizado contra $enemy ($bonus de dano)';
  }

  @override
  String get roomChoiceTitle => 'ESCOLHE O CAMINHO';

  @override
  String get upgradeChoiceTitle => 'ESCOLHE CITOCINA / RECETOR';

  @override
  String get upgradeInfoTooltip => 'O que é isto? (Léxico)';

  @override
  String hudStartingIn(int secs) {
    return 'COMEÇA DAQUI A $secs s';
  }

  @override
  String hudWaveIn(int wave, int secs) {
    return 'VAGA $wave DAQUI A $secs s';
  }

  @override
  String hudWave(String wave) {
    return 'VAGA $wave';
  }

  @override
  String hudWaveCleared(int wave) {
    return 'VAGA $wave — LIMPA!';
  }

  @override
  String bookToastOne(String name) {
    return 'Nova página no livro: $name';
  }

  @override
  String bookToastMany(String name, int count) {
    return 'Novas páginas no livro: $name e mais ($count)';
  }

  @override
  String get tutorialMove => 'Arrasta o dedo para nadar';

  @override
  String get tutorialDash => 'Desliza depressa para te esquivares';

  @override
  String get tutorialNova => 'Desenha um círculo para atacar em redor';

  @override
  String get tutorialGate => 'Tudo limpo! Segue a seta até ao portão';

  @override
  String shopBuy(String price) {
    return 'COMPRAR POR $price';
  }

  @override
  String get shopOnce => 'Compra única, sem subscrição.';

  @override
  String get shopRestore => 'RESTAURAR COMPRAS';

  @override
  String get shopPassInfo =>
      'Uma só compra desbloqueia o conteúdo pago em todas as apps Ol1n que suportam o Pass.';

  @override
  String get shopPending =>
      'O pagamento aguarda aprovação. O conteúdo será desbloqueado quando for concluído.';

  @override
  String get shopFailed => 'A compra não foi concluída. Tenta novamente.';

  @override
  String get shopNothing => 'Não há compras para restaurar.';

  @override
  String get shopLocked => 'Bloqueado';

  @override
  String get menuControls => 'CONTROLOS';

  @override
  String get tutorialCharge =>
      'Desliza depressa duas vezes na mesma direção para atravessar inimigos';

  @override
  String get tutorialReturn =>
      'Desliza para lá e para cá para afastar inimigos';

  @override
  String get tutorialBurst =>
      'Desenha um círculo para explodir em redor em troca de alguma vida';

  @override
  String get tutorialNet =>
      'Desliza para lá e para cá para prender inimigos numa rede';

  @override
  String get controlsAuto =>
      'Atacas automaticamente quando há um inimigo perto.';

  @override
  String get controlsSupplies =>
      'Os pontos em baixo são as tuas esquivas. A barra azul é energia para ataques especiais.';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get menuSubtitle => 'Célula imune contra infecção';

  @override
  String menuMemoryCells(String name, int count, int hp) {
    return '$name: $count  ·  +$hp HP máx.';
  }

  @override
  String get menuStartRun => 'INICIAR PARTIDA';

  @override
  String get menuBook => 'LÉXICO';

  @override
  String get menuSoundOn => 'SOM: LIGADO';

  @override
  String get menuSoundOff => 'SOM: DESLIGADO';

  @override
  String get menuStatsOn => 'ESTATÍSTICAS: LIGADO';

  @override
  String get menuStatsOff => 'ESTATÍSTICAS: DESLIGADO';

  @override
  String get menuRate => 'AVALIE O JOGO';

  @override
  String get pauseTitle => 'PAUSA';

  @override
  String get pauseResume => 'CONTINUAR';

  @override
  String get pauseRestart => 'REINICIAR PARTIDA';

  @override
  String get backToMenu => 'VOLTAR AO MENU';

  @override
  String get gameOverTitle => 'FIM DE JOGO';

  @override
  String gameOverWaves(int count) {
    return 'Ondas sobrevividas: $count';
  }

  @override
  String get gameOverInstant => 'Você caiu logo de cara.';

  @override
  String get gameOverCause => 'O QUE ME MATOU?';

  @override
  String get gameOverRetry => 'TENTAR DE NOVO';

  @override
  String get runWonTitle => 'IMUNIDADE ALCANÇADA';

  @override
  String get runWonSubtitle => 'Patógeno destruído. O hospedeiro sobreviveu.';

  @override
  String get runWonNewRun => 'NOVA PARTIDA';

  @override
  String metaCellsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count células de memória',
      one: '+1 célula de memória',
    );
    return '$_temp0';
  }

  @override
  String metaVaccinationHint(String enemy, String bonus) {
    return 'Da próxima vez: imunizado contra $enemy ($bonus de dano)';
  }

  @override
  String get roomChoiceTitle => 'ESCOLHA O CAMINHO';

  @override
  String get upgradeChoiceTitle => 'ESCOLHA CITOCINA / RECEPTOR';

  @override
  String get upgradeInfoTooltip => 'O que é isso? (Léxico)';

  @override
  String hudStartingIn(int secs) {
    return 'COMEÇA EM $secs s';
  }

  @override
  String hudWaveIn(int wave, int secs) {
    return 'ONDA $wave EM $secs s';
  }

  @override
  String hudWave(String wave) {
    return 'ONDA $wave';
  }

  @override
  String hudWaveCleared(int wave) {
    return 'ONDA $wave — LIMPA!';
  }

  @override
  String bookToastOne(String name) {
    return 'Nova página no livro: $name';
  }

  @override
  String bookToastMany(String name, int count) {
    return 'Novas páginas no livro: $name e mais ($count)';
  }

  @override
  String get tutorialMove => 'Arraste o dedo para nadar';

  @override
  String get tutorialDash => 'Deslize rápido para desviar';

  @override
  String get tutorialNova => 'Desenhe um círculo para atacar ao redor';

  @override
  String get tutorialGate => 'Tudo limpo! Siga a seta até o portão';

  @override
  String shopBuy(String price) {
    return 'COMPRAR POR $price';
  }

  @override
  String get shopOnce => 'Compra única, sem assinatura.';

  @override
  String get shopRestore => 'RESTAURAR COMPRAS';

  @override
  String get shopPassInfo =>
      'Uma única compra libera o conteúdo pago em todos os apps da Ol1n que aceitam o Pass.';

  @override
  String get shopPending =>
      'O pagamento aguarda aprovação. O conteúdo será liberado quando for concluído.';

  @override
  String get shopFailed => 'A compra não foi concluída. Tente de novo.';

  @override
  String get shopNothing => 'Não há compras para restaurar.';

  @override
  String get shopLocked => 'Bloqueado';

  @override
  String get menuControls => 'CONTROLES';

  @override
  String get tutorialCharge =>
      'Deslize rápido duas vezes na mesma direção para atravessar inimigos';

  @override
  String get tutorialReturn =>
      'Deslize para lá e para cá para afastar inimigos';

  @override
  String get tutorialBurst =>
      'Desenhe um círculo para explodir ao redor em troca de um pouco de vida';

  @override
  String get tutorialNet =>
      'Deslize para lá e para cá para prender inimigos numa rede';

  @override
  String get controlsAuto =>
      'Você ataca automaticamente quando há um inimigo perto.';

  @override
  String get controlsSupplies =>
      'Os pontos embaixo são suas esquivas. A barra azul é energia para ataques especiais.';
}
