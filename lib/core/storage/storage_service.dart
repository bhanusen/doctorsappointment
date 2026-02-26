import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';

class StorageService {
  static const String _tokenKey = 'jwt_token';
  static const String _userBox = 'user_box';
  static const String _settingsBox = 'settings_box';

  late FlutterSecureStorage _secureStorage;

  Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(_userBox);
    await Hive.openBox(_settingsBox);
    _secureStorage = const FlutterSecureStorage();
  }

  // Secure Storage for Tokens
  Future<void> saveToken(String token) async {
    await _secureStorage.write(key: _tokenKey, value: token);
  }

  Future<String?> getToken() async {
    return await _secureStorage.read(key: _tokenKey);
  }

  Future<void> deleteToken() async {
    await _secureStorage.delete(key: _tokenKey);
  }

  // Hive for persistent data/settings
  Box get userBox => Hive.box(_userBox);
  Box get settingsBox => Hive.box(_settingsBox);

  Future<void> clearAll() async {
    await Hive.box(_userBox).clear();
    await _secureStorage.deleteAll();
  }
}
