import 'package:mima_flutter/core/constants/api.dart';
import 'package:mima_flutter/core/networks/services/base_api_service.dart';

class AuthApiService extends BaseApiService {
  Future<Map<String, dynamic>?> verifyToken() async {
    return await get(
      endpoint: '${ApiEndpoint.auth}/verify-token',
      fromJson: (json) => {
        'success': json['success'],
        'user': json['user'],
      },
    );
  }

  Future<Map<String, dynamic>?> login(String email, String password) async {
    return await post(
      endpoint: '${ApiEndpoint.auth}/login',
      body: {'email': email, 'password': password},
      fromJson: (json) => {
        'accessToken': json['accessToken'],
        'refreshToken': json['refreshToken'],
      },
    );
  }

  Future<Map<String, dynamic>?> register(
    String email,
    String password,
    String confirmPassword,
  ) async {
    return await post(
      endpoint: '${ApiEndpoint.auth}/register',
      body: {
        'email': email,
        'password': password,
        'confirmPassword': confirmPassword
      },
      fromJson: (json) => {
        'accessToken': json['accessToken'],
        'refreshToken': json['refreshToken'],
      },
    );
  }

  Future<String?> refreshAccessToken(String refreshToken) async {
    return await post(
        endpoint: '${ApiEndpoint.auth}/refresh',
        body: {'refreshToken': refreshToken},
        fromJson: (json) => json.toString());
  }
}
