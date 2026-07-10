import 'package:shared_preferences/shared_preferences.dart';

class TokenStorage {
  static final TokenStorage instance = TokenStorage._();
  TokenStorage._();

  SharedPreferences? _prefs;

  static const _keyAccessToken = 'access_token';
  static const _keyRefreshToken = 'refresh_token';

  Future<void> _init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _init();
    await Future.wait([
      _prefs!.setString(_keyAccessToken, accessToken),
      _prefs!.setString(_keyRefreshToken, refreshToken),
    ]);
  }

  Future<String?> getAccessToken() async {
    await _init();
    return _prefs?.getString(_keyAccessToken);
  }

  Future<String?> getRefreshToken() async {
    await _init();
    return _prefs?.getString(_keyRefreshToken);
  }

  Future<void> saveAccessToken(String token) async {
    await _init();
    await _prefs!.setString(_keyAccessToken, token);
  }

  Future<void> clearAll() async {
    await _init();
    await Future.wait([
      _prefs!.remove(_keyAccessToken),
      _prefs!.remove(_keyRefreshToken),
    ]);
  }

  Future<bool> hasTokens() async {
    await _init();
    final token = _prefs?.getString(_keyAccessToken);
    return token != null && token.isNotEmpty;
  }
}