import 'package:mima_flutter/core/constants/api.dart';
import 'package:mima_flutter/core/networks/services/base_api_service.dart';
import 'package:mima_flutter/data/models/user_model.dart';

class UserApiService extends BaseApiService {
  Future<List<UserModel>?> getAllUser(int page) async {
    return await get(
      endpoint: ApiEndpoint.user,
      queries: {'page': page},
      fromJson: (json) => (json['data'] as List)
          .map<UserModel>((element) => UserModel.fromJson(element))
          .toList(),
    );
  }

  Future<UserModel?> getUserById(String userId) async {
    return await get(
      endpoint: ApiEndpoint.user,
      params: userId,
      fromJson: (json) => UserModel.fromJson(json),
    );
  }

  Future<UserModel?> createUser(UserModel data) async {
    return await post(
      endpoint: ApiEndpoint.user,
      body: data.toJson(),
      fromJson: (json) => UserModel.fromJson(json),
    );
  }

  Future<UserModel?> editUserPassword(String userId, UserModel data) async {
    return await update(
      endpoint: '${ApiEndpoint.user}/password',
      params: userId,
      body: data.toJson(),
      fromJson: (json) => UserModel.fromJson(json),
    );
  }

  Future<UserModel?> editUserAccountId(String userId, UserModel data) async {
    return await update(
      endpoint: '${ApiEndpoint.user}/account',
      params: userId,
      body: data.toJson(),
      fromJson: (json) => UserModel.fromJson(json),
    );
  }

  Future<UserModel?> deleteUser(String userId) async {
    return await delete(
      endpoint: ApiEndpoint.user,
      params: userId,
      fromJson: (json) => UserModel.fromJson(json),
    );
  }
}
