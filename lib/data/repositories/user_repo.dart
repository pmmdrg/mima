import 'package:mima_flutter/core/networks/services/user_api_service.dart';
import 'package:mima_flutter/data/models/user_model.dart';
import 'package:mima_flutter/data/repositories/base_repo.dart';
import 'package:mima_flutter/domain/entities/user.dart';

class UserRepo extends BaseRepo<User> {
  UserRepo(this._userApiService);

  final UserApiService _userApiService;

  @override
  Future<User?> create(User entity) async {
    final UserModel? data =
        await _userApiService.createUser(UserModel.fromEntity(entity));

    return data?.toEntity();
  }

  @override
  Future<User?> delete(String userId) async {
    final UserModel? data = await _userApiService.deleteUser(userId);

    return data?.toEntity();
  }

  @override
  Future<List<User>> getAll(int page) async {
    final List<UserModel>? data = await _userApiService.getAllUser(page);

    return data?.map((user) => user.toEntity()).toList() ?? [];
  }

  @override
  Future<User?> getById(String userId) async {
    final UserModel? data = await _userApiService.getUserById(userId);

    return data?.toEntity();
  }

  @override
  Future<User?> update(User entity, String userId) async {
    final UserModel? data =
        await _userApiService.editUser(userId, UserModel.fromEntity(entity));

    return data?.toEntity();
  }
}
