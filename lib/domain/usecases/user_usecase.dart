import 'package:mima_flutter/data/repositories/user_repo.dart';
import 'package:mima_flutter/domain/entities/user.dart';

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

class UpdateUserUseCase {
  const UpdateUserUseCase(this._userRepo);

  final UserRepo _userRepo;

  Future<User?> execute(User entity, String userId) async {
    return await _userRepo.update(entity, userId);
  }
}

class DeleteUserUseCase {
  const DeleteUserUseCase(this._userRepo);

  final UserRepo _userRepo;

  Future<User?> execute(String userId) async {
    return await _userRepo.delete(userId);
  }
}
