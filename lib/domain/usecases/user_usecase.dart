import 'package:mima_flutter/data/repositories/user_repo.dart';
import 'package:mima_flutter/domain/entities/user.dart';

class GetUserUseCase {
  const GetUserUseCase(this.userRepo);

  final UserRepo userRepo;

  Future<List<User>> execute() async {
    return await userRepo.getAll() ?? [];
  }
}

class GetUserByIdUseCase {
  const GetUserByIdUseCase(this.userRepo);

  final UserRepo userRepo;

  Future<User?> execute(String userId) async {
    return await userRepo.getById(userId);
  }
}

class CreateUserUseCase {
  const CreateUserUseCase(this.userRepo);

  final UserRepo userRepo;

  Future<User?> execute(User entity) async {
    return await userRepo.create(entity);
  }
}

class UpdateUserUseCase {
  const UpdateUserUseCase(this.userRepo);

  final UserRepo userRepo;

  Future<User?> execute(User entity, String userId) async {
    return await userRepo.update(entity, userId);
  }
}

class DeleteUserUseCase {
  const DeleteUserUseCase(this.userRepo);

  final UserRepo userRepo;

  Future<User?> execute(String userId) async {
    return await userRepo.delete(userId);
  }
}
