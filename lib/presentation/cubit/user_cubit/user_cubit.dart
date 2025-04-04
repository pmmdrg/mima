import 'package:mima_flutter/core/mixins/cubit_mixin.dart';
import 'package:mima_flutter/core/networks/services/user_api_service.dart';
import 'package:mima_flutter/data/repositories/user_repo.dart';
import 'package:mima_flutter/domain/entities/user.dart';
import 'package:mima_flutter/domain/usecases/user_usecase.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';

class UserCubit extends BaseCubit<BaseState<User?>> with CubitMixin<User?> {
  UserCubit() : super(BaseState(initialState: null));

  static final UserRepo _userRepo = UserRepo(UserApiService());

  final GetUserByIdUseCase getUserByIdUseCase = GetUserByIdUseCase(_userRepo);
  final CreateUserUseCase createUserUseCase = CreateUserUseCase(_userRepo);
  final UpdateUserUseCase updateUserUseCase = UpdateUserUseCase(_userRepo);
  final DeleteUserUseCase deleteUserUseCase = DeleteUserUseCase(_userRepo);

  Future<void> getUserByUserId(String userId) async {
    cubitHandler(await getUserByIdUseCase.execute(userId));
  }

  Future<void> createUser(User entity) async {
    cubitHandler(await createUserUseCase.execute(entity));
  }

  Future<void> updateUser(String userId, User entity) async {
    cubitHandler(await updateUserUseCase.execute(entity, userId));
  }

  Future<void> deleteUser(String userId) async {
    cubitHandler(await deleteUserUseCase.execute(userId));
  }
}

class ListUserCubit extends BaseCubit<BaseState<List<User>>>
    with CubitMixin<List<User>> {
  ListUserCubit() : super(BaseState(initialState: []));

  static final UserRepo _userRepo = UserRepo(UserApiService());

  final GetUserUseCase getUserUseCase = GetUserUseCase(_userRepo);

  Future<void> getAllUser() async {
    cubitHandler(await getUserUseCase.execute());
  }
}
