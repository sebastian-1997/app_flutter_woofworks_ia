import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static final FlutterSecureStorage _storage = FlutterSecureStorage();

  static const String _userTokenKey = 'userToken';

  static Future<void> setUserToken(String token) async {
    await _storage.write(key: _userTokenKey, value: token);
  }

  static Future<String?> getUserToken() async {
    return await _storage.read(key: _userTokenKey);
  }

  // Método adicional para borrar el token, útil para el logout
  static Future<void> deleteUserToken() async {
    await _storage.delete(key: _userTokenKey);
  }
}
