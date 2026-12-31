import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:ol1n_pass/ol1n_pass.dart';

/// Slug hry v katalogu Ol1n Passu.
const kPassSlug = 'immunorun';

// Hodnoty dává jen release workflow; bez nich build Pass vůbec nemá.
const _iosKey        = String.fromEnvironment('RC_IOS_KEY');
const _androidKey    = String.fromEnvironment('RC_ANDROID_KEY');
const _keychainGroup = String.fromEnvironment('PASS_KEYCHAIN_GROUP');

bool get _configured =>
    !kIsWeb &&
    ((Platform.isIOS && _iosKey.isNotEmpty) ||
        (Platform.isAndroid && _androidKey.isNotEmpty));

/// Spustí Ol1n Pass a nečeká na něj; null, když ho build nemá.
PassService? startPass() {
  if (!_configured) return null;
  final pass = PassService.instance;
  unawaited(pass
      .init(const PassConfig(
        appSlug:                 kPassSlug,
        revenueCatApiKeyIos:     _iosKey,
        revenueCatApiKeyAndroid: _androidKey,
        iosKeychainAccessGroup:  _keychainGroup,
      ))
      .catchError((Object e) => debugPrint('Ol1n Pass: $e')));
  return pass;
}
