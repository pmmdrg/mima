import 'package:mima_flutter/data/models/user_model.dart';
import 'package:mima_flutter/data/repositories/base_repo.dart';

class UserRepo extends BaseRepo<UserModel> {
  @override
  Future<void> create(UserModel entity) {
    // TODO: implement create
    throw UnimplementedError();
  }

  @override
  Future<void> delete(String id) {
    // TODO: implement delete
    throw UnimplementedError();
  }

  @override
  Future<List<UserModel>> getAll() {
    // TODO: implement getAll
    throw UnimplementedError();
  }

  @override
  Future<UserModel> getById(String id) {
    // TODO: implement getById
    throw UnimplementedError();
  }

  @override
  Future<void> update(UserModel entity, String id) {
    // TODO: implement update
    throw UnimplementedError();
  }
}
