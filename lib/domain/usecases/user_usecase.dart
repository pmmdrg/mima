import 'package:mima_flutter/data/repositories/user_repo.dart';
import 'package:mima_flutter/domain/entities/user/user.dart';

class GetUserUseCase {
  const GetUserUseCase(this._userRepo);

  final UserRepo _userRepo;

  Future<List<User>> execute(int page) async {
    return await _userRepo.getAll(page);
  }
}

class GetUserByIdUseCase {
  const GetUserByIdUseCase(this._userRepo);

  final UserRepo _userRepo;

  Future<User?> execute(String userId) async {
    return await _userRepo.getById(userId);
  }
}

class CreateUserUseCase {
  const CreateUserUseCase(this._userRepo);

  final UserRepo _userRepo;

  Future<User?> execute(User entity) async {
    return await _userRepo.create(entity);
  }
}

class UpdateUserAccountIdUseCase {
  const UpdateUserAccountIdUseCase(this._userRepo);

  final UserRepo _userRepo;

  Future<User?> execute(User entity, String userId) async {
    return await _userRepo.updateAccountId(entity, userId);
  }
}

class UpdateUserPasswordUseCase {
  const UpdateUserPasswordUseCase(this._userRepo);

  final UserRepo _userRepo;

  Future<User?> execute(User entity, String userId) async {
    return await _userRepo.updatePassword(entity, userId);
  }
}

class DeleteUserUseCase {
  const DeleteUserUseCase(this._userRepo);

  final UserRepo _userRepo;

  Future<User?> execute(String userId) async {
    return await _userRepo.delete(userId);
  }
}
