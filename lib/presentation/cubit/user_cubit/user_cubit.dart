import 'package:mima_flutter/core/networks/services/user_api_service.dart';
import 'package:mima_flutter/data/repositories/user_repo.dart';
import 'package:mima_flutter/domain/entities/user.dart';
import 'package:mima_flutter/domain/usecases/user_usecase.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';

class UserCubit extends BaseCubit<User?> {
  UserCubit() : super(null);

  static final UserRepo _userRepo = UserRepo(UserApiService());

  final GetUserByIdUseCase getUserByIdUseCase = GetUserByIdUseCase(_userRepo);
  final CreateUserUseCase createUserUseCase = CreateUserUseCase(_userRepo);
  final UpdateUserUseCase updateUserUseCase = UpdateUserUseCase(_userRepo);
  final DeleteUserUseCase deleteUserUseCase = DeleteUserUseCase(_userRepo);

  Future<void> getUserByUserId(String userId) async {
    safeEmit(await getUserByIdUseCase.execute(userId));
  }

  Future<void> createUser(User entity) async {
    safeEmit(await createUserUseCase.execute(entity));
  }

  Future<void> updateUser(String userId, User entity) async {
    safeEmit(await updateUserUseCase.execute(entity, userId));
  }

  Future<void> deleteUser(String userId) async {
    safeEmit(await deleteUserUseCase.execute(userId));
  }
}

class ListUserCubit extends BaseCubit<List<User>> {
  ListUserCubit() : super([]);

  static final UserRepo _userRepo = UserRepo(UserApiService());

  final GetUserUseCase getUserUseCase = GetUserUseCase(_userRepo);

  Future<void> getAllUser() async {
    safeEmit(await getUserUseCase.execute());
  }
}
