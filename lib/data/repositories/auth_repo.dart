import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mima_flutter/core/networks/services/auth_api_service.dart';

class AuthRepo {
  AuthRepo(this._authApiService);

  final AuthApiService _authApiService;

  Future<void> login(String email, String password) async {
    final Map<String, dynamic>? data =
        await _authApiService.login(email, password);

    if (data != null) {
      const FlutterSecureStorage secureStorage = FlutterSecureStorage();

      await secureStorage.deleteAll();
      await secureStorage.write(key: 'accessToken', value: data['accessToken']);
      await secureStorage.write(
          key: 'refreshToken', value: data['refreshToken']);
    }
  }

  Future<void> register(
    String email,
    String password,
    String confirmPassword,
  ) async {
    final Map<String, dynamic>? data =
        await _authApiService.register(email, password, confirmPassword);

    if (data != null) {
      const FlutterSecureStorage secureStorage = FlutterSecureStorage();

      await secureStorage.deleteAll();
      await secureStorage.write(key: 'accessToken', value: data['accessToken']);
      await secureStorage.write(
          key: 'refreshToken', value: data['refreshToken']);
    }
  }

  Future<void> refreshAccessToken(String refreshToken) async {
    final String? data = await _authApiService.refreshAccessToken(refreshToken);

    if (data != null && data.isNotEmpty) {
      const FlutterSecureStorage secureStorage = FlutterSecureStorage();

      await secureStorage.delete(key: 'accessToken');
      await secureStorage.write(key: 'accessToken', value: data);
    }
  }

  Future<void> logout() async {
    const FlutterSecureStorage secureStorage = FlutterSecureStorage();

    await secureStorage.deleteAll();
  }
}
