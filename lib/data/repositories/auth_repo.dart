import 'package:mima_flutter/core/mixins/app_mixin.dart';
import 'package:mima_flutter/core/networks/services/auth_api_service.dart';

class AuthRepo with AppMixin {
  AuthRepo(this._authApiService);

  final AuthApiService _authApiService;

  Future<void> login(String email, String password) async {
    final Map<String, dynamic>? data =
        await _authApiService.login(email, password);

    if (data != null) {
      await clearStorage();
      await saveAccessToken(data['accessToken']);
      await saveRefreshToken(data['refreshToken']);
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
      await clearStorage();
      await saveAccessToken(data['accessToken']);
      await saveRefreshToken(data['refreshToken']);
    }
  }

  Future<void> refreshAccessToken(String refreshToken) async {
    final String? data = await _authApiService.refreshAccessToken(refreshToken);

    if (data?.isNotEmpty == true) {
      await saveAccessToken(data!);
    }
  }

  Future<void> logout() async {
    await clearStorage();
  }

  Future<bool> verifyToken() async {
    final Map<String, dynamic>? data = await _authApiService.verifyToken();

    return data?['success'] ?? false;
  }
}
