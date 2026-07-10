import 'package:shared_preferences/shared_preferences.dart';

class ServerConfigStorage {
  static final ServerConfigStorage instance = ServerConfigStorage._();
  ServerConfigStorage._();

  static const _keyServerUrl = 'server_url';
  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  String? get savedUrl => _prefs?.getString(_keyServerUrl);

  Future<void> saveUrl(String url) async {
    await _prefs?.setString(_keyServerUrl, url);
  }

  Future<void> clearUrl() async {
    await _prefs?.remove(_keyServerUrl);
  }
}
