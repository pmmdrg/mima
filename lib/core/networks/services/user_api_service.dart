import 'package:mima_flutter/core/constants/api.dart';
import 'package:mima_flutter/core/networks/services/base_api_service.dart';
import 'package:mima_flutter/data/models/user_model.dart';

class UserApiService extends BaseApiService {
  Future<List<UserModel>?> getAllUser() async {
    return await get(
      endpoint: ApiEndpoint.user,
      fromJson: (json) {
        return (json as List)
            .map((element) => UserModel.fromJson(element))
            .toList();
      },
    );
  }

  Future<UserModel?> getUserById(String uid) async {
    return await get(
      endpoint: '${ApiEndpoint.user}/$uid',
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

  Future<UserModel?> editUser(String uid, UserModel data) async {
    return await update(
      endpoint: '${ApiEndpoint.user}/$uid',
      body: data.toJson(),
      fromJson: (json) => UserModel.fromJson(json),
    );
  }

  Future<UserModel?> deleteUser(String uid) async {
    return await delete(
      endpoint: '${ApiEndpoint.user}/$uid',
      fromJson: (json) => UserModel.fromJson(json),
    );
  }
}
