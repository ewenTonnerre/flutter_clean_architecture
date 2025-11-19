import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// This class deal with token and shared preferences
class UserSecureStorage {
  final FlutterSecureStorage _storage;

  const UserSecureStorage({required FlutterSecureStorage storage})
      : _storage = storage;

  static const token = null;

  Future setToken(String? token) async =>
      _storage.write(key: 'token', value: token);

  Future<String?> getToken() async => _storage.read(key: 'token');
}
