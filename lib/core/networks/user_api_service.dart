import 'package:mima_flutter/core/constants/api.dart';
import 'package:mima_flutter/core/networks/base_api_service.dart';
import 'package:mima_flutter/data/models/user_model.dart';

class UserApiService extends BaseApiService {
  Future<UserModel?> getUserById(String uid) async {
    return await get(
        '${ApiEndpoint.user}/$uid', (json) => UserModel.fromJson(json));
  }

  Future<UserModel?> createUser(String email, String dateOfBirth) async {
    return await post(
        ApiEndpoint.user,
        {'email': email, 'dateOfBirth': dateOfBirth},
        (json) => UserModel.fromJson(json));
  }
}
