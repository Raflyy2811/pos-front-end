import 'package:flutter/foundation.dart';
import 'package:pos_flutter/core/storage/server_config_storage.dart';

enum AppEnvironment { local, cloud }

class AppConfig {
  // Ganti ke .cloud saat deploy ke server
  static const AppEnvironment environment = AppEnvironment.local;

  // Cloud URL — isi saat sudah punya server
  static const String _cloudUrl = 'https://api.yourdomain.com';

  // Resolve base URL otomatis berdasarkan platform & environment
  static String get apiBaseUrl {
    if (environment == AppEnvironment.cloud) {
      return const String.fromEnvironment('API_URL', defaultValue: _cloudUrl);
    }

    // Local mode
    if (kIsWeb || _isDesktop) {
      return 'http://localhost:3000';
    }

    // Android/iOS — ambil dari settings yang disimpan user
    final saved = ServerConfigStorage.instance.savedUrl;
    return saved ?? 'http://192.168.1.1:3000';
  }

  static bool get _isDesktop {
    if (kIsWeb) return false;
    return defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.linux ||
        defaultTargetPlatform == TargetPlatform.macOS;
  }

  // Timeout settings
  static const int connectTimeoutMs = 5000;
  static const int receiveTimeoutMs = 15000;
  static const int maxRetryAttempts = 3;

  // App info
  static const String appName = 'POS System';
  static const String appVersion = '1.0.0';
}
