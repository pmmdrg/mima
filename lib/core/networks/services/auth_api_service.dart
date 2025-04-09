import 'package:mima_flutter/core/constants/api.dart';
import 'package:mima_flutter/core/networks/services/base_api_service.dart';
import 'package:mima_flutter/data/models/user_model.dart';

class AuthApiService extends BaseApiService {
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

  Future<UserModel?> register(
      String email, String password, String confirmPassword) async {
    return await post(
        endpoint: '${ApiEndpoint.auth}/register',
        body: {
          'email': email,
          'password': password,
          'confirmPassword': confirmPassword
        },
        fromJson: (json) => UserModel.fromJson(json));
  }

  Future<String?> refreshAccessToken(String refreshToken) async {
    return await post(
        endpoint: '${ApiEndpoint.auth}/refresh',
        body: {'refreshToken': refreshToken},
        fromJson: (json) => json.toString());
  }
}
