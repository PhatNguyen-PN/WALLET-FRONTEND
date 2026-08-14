import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageService {
  static const accessKey = 'access_token';
  static const refreshKey = 'refresh_token';
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<void> saveTokens(String access, String refresh) async {
    await _storage.write(key: accessKey, value: access);
    await _storage.write(key: refreshKey, value: refresh);
  }

  Future<String?> accessToken() => _storage.read(key: accessKey);
  Future<String?> refreshToken() => _storage.read(key: refreshKey);

  Future<void> clear() async {
    await _storage.delete(key: accessKey);
    await _storage.delete(key: refreshKey);
  }
}
