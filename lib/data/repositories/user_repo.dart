import 'package:mima_flutter/core/networks/services/user_api_service.dart';
import 'package:mima_flutter/data/models/user_model.dart';
import 'package:mima_flutter/data/repositories/base_repo.dart';

class UserRepo extends BaseRepo<UserModel> {
  UserRepo(this._userApiService);

  final UserApiService _userApiService;

  @override
  Future<UserModel?> create(UserModel entity) async {
    return await _userApiService.createUser(entity);
  }

  @override
  Future<UserModel?> delete(String uid) async {
    return await _userApiService.deleteUser(uid);
  }

  @override
  Future<List<UserModel>?> getAll() async {
    return await _userApiService.getAllUser();
  }

  @override
  Future<UserModel?> getById(String uid) async {
    return await _userApiService.getUserById(uid);
  }

  @override
  Future<UserModel?> update(UserModel entity, String uid) async {
    return await _userApiService.editUser(uid, entity);
  }
}
