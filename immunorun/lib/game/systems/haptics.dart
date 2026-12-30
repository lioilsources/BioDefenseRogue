// Vibrace jen na telefonu a tabletu; sílu i vypnutí řídí nastavení systému.

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class Haptics {
  const Haptics();

  static bool get _mobile =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.android);

  void dash()     => _run(HapticFeedback.lightImpact);
  void nova()     => _run(HapticFeedback.mediumImpact);
  void hurt()     => _run(HapticFeedback.mediumImpact);
  void bossRage() => _run(HapticFeedback.heavyImpact);
  void runEnd()   => _run(HapticFeedback.heavyImpact);
  void pick()     => _run(HapticFeedback.selectionClick);

  void _run(Future<void> Function() effect) {
    if (_mobile) effect().ignore();
  }
}
