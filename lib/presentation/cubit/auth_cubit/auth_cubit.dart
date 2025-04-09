import 'dart:async';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mima_flutter/core/constants/other_constants.dart';
import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/core/mixins/cubit_mixin.dart';
import 'package:mima_flutter/core/networks/services/auth_api_service.dart';
import 'package:mima_flutter/core/utils/app_utils.dart';
import 'package:mima_flutter/data/repositories/auth_repo.dart';
import 'package:mima_flutter/domain/entities/auth.dart';
import 'package:mima_flutter/domain/usecases/auth_usecase.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';

class AuthCubit extends BaseCubit<BaseState<Auth>> with CubitMixin<Auth> {
  AuthCubit() : super(BaseState(initialState: const Auth()));

  static final AuthRepo _authRepo = AuthRepo(AuthApiService());

  final LoginUseCase _loginUseCase = LoginUseCase(_authRepo);
  final RegisterUseCase _registerUseCase = RegisterUseCase(_authRepo);
  final RefreshAccessTokenUseCase _refreshAccessTokenUseCase =
      RefreshAccessTokenUseCase(_authRepo);
  final LogoutUseCase _logoutUseCase = LogoutUseCase(_authRepo);
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  Future<void> login(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      safeEmit(state.copyWith(
        isError: true,
        message: 'Email and password can not be empty',
      ));
    } else {
      safeEmit(state.copyWith(isLoading: true));

      try {
        await _loginUseCase.execute(email, password);

        final String accessToken =
            await _secureStorage.read(key: 'accessToken') ?? '';
        final Map<String, dynamic> userData =
            AppUtils.extractUserData(accessToken);
        final Auth newAuthState = Auth(
          isLoggedIn: true,
          userId: userData['userId'],
          role: userData['role'] == 'admin' ? Role.admin : Role.user,
        );

        safeEmit(state.copyWith(
          state: newAuthState,
          isLoading: false,
          isSuccess: true,
        ));
      } catch (_) {
        safeEmit(state.copyWith(
          isLoading: false,
          isError: true,
          message:
              '${AppStrings.canNotLogin}, ${AppStrings.somethingWentWrong}',
        ));
      }
    }
  }

  Future<void> register(
      String email, String password, String confirmPassword) async {
    if (password != confirmPassword) {
      safeEmit(state.copyWith(
        isError: true,
        message: AppStrings.confirmPasswordDoesNotMatch,
      ));
    } else {
      try {
        await _registerUseCase.execute(email, password, confirmPassword);

        safeEmit(state.copyWith(
          isLoading: false,
          isSuccess: true,
        ));
      } catch (error) {
        safeEmit(state.copyWith(
          isLoading: false,
          isError: true,
          message: error.toString(),
        ));
      }
    }
  }

  Future<void> refreshAccessToken(String refreshToken) async {
    safeEmit(state.copyWith(isLoading: true));
    try {
      await _refreshAccessTokenUseCase.execute(refreshToken);

      safeEmit(state.copyWith(
        isLoading: false,
        isSuccess: true,
      ));
    } catch (error) {
      safeEmit(state.copyWith(
        isLoading: false,
        isError: true,
        message: error.toString(),
      ));
    }
  }

  Future<void> logout() async {
    safeEmit(state.copyWith(isLoading: true));
    try {
      await _logoutUseCase.execute();

      safeEmit(state.copyWith(
        state: const Auth(),
        isLoading: false,
        isSuccess: true,
      ));
    } catch (error) {
      safeEmit(state.copyWith(
        isLoading: false,
        isError: true,
        message: error.toString(),
      ));
    }
  }
}
