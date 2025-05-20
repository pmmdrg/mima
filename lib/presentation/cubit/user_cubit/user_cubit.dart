import 'package:mima_flutter/core/mixins/cubit_mixin.dart';
import 'package:mima_flutter/core/networks/services/user_api_service.dart';
import 'package:mima_flutter/data/repositories/user_repo.dart';
import 'package:mima_flutter/domain/entities/user/user.dart';
import 'package:mima_flutter/domain/usecases/user_usecase.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';

class UserCubit extends BaseCubit<User?> with CubitMixin<User?> {
  UserCubit() : super(BaseState(value: null, status: StateStatus.initial));

  static final UserRepo _userRepo = UserRepo(UserApiService());

  final GetUserByIdUseCase _getUserByIdUseCase = GetUserByIdUseCase(_userRepo);
  final CreateUserUseCase _createUserUseCase = CreateUserUseCase(_userRepo);
  final UpdateUserPasswordUseCase _updateUserPasswordUseCase =
      UpdateUserPasswordUseCase(_userRepo);
  final UpdateUserAccountIdUseCase _updateUserAccountIdUseCase =
      UpdateUserAccountIdUseCase(_userRepo);
  final DeleteUserUseCase _deleteUserUseCase = DeleteUserUseCase(_userRepo);

  void getUserById(String userId) {
    cubitHandler(_getUserByIdUseCase.execute(userId));
  }

  void createUser(User entity) {
    cubitHandler(_createUserUseCase.execute(entity));
  }

  void updateUserPassword(String userId, User entity) {
    cubitHandler(_updateUserPasswordUseCase.execute(entity, userId));
  }

  void updateUserAccountId(String userId, User entity) {
    cubitHandler(_updateUserAccountIdUseCase.execute(entity, userId));
  }

  void deleteUser(String userId) {
    cubitHandler(_deleteUserUseCase.execute(userId));
  }
}

class ListUserCubit extends BaseCubit<List<User>>
    with ListCubitMixin<List<User>> {
  ListUserCubit() : super(BaseState(value: []));

  static final UserRepo _userRepo = UserRepo(UserApiService());

  final GetUserUseCase _getUserUseCase = GetUserUseCase(_userRepo);

  void getAllUser() {
    cubitHandler(_getUserUseCase.execute(1));
  }

  @override
  void loadMore() {
    cubitHandler(_getUserUseCase.execute(state.page), addToPrevState: true);
  }
}
