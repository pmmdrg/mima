import 'dart:async';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:mima_flutter/core/constants/other_constants.dart';
import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/core/mixins/app_mixin.dart';
import 'package:mima_flutter/core/mixins/cubit_mixin.dart';
import 'package:mima_flutter/core/networks/services/auth_api_service.dart';
import 'package:mima_flutter/core/networks/services/socket_service.dart';
import 'package:mima_flutter/core/networks/services/user_api_service.dart';
import 'package:mima_flutter/core/utils/app_utils.dart';
import 'package:mima_flutter/data/repositories/auth_repo.dart';
import 'package:mima_flutter/data/repositories/user_repo.dart';
import 'package:mima_flutter/domain/entities/auth/auth.dart';
import 'package:mima_flutter/domain/entities/user/user.dart';
import 'package:mima_flutter/domain/usecases/auth_usecase.dart';
import 'package:mima_flutter/presentation/cubit/account_cubit/account_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';

class AuthCubit extends BaseCubit<Auth> with CubitMixin<Auth>, AppMixin {
  AuthCubit()
      : super(BaseState(
          value: const Auth(isLoggedIn: true),
          status: StateStatus.initial,
        )) {
    _onAppStarted();
  }

  static final AuthRepo _authRepo = AuthRepo(AuthApiService());
  static final UserRepo _userRepo = UserRepo(UserApiService());

  final LoginUseCase _loginUseCase = LoginUseCase(_authRepo);
  final RegisterUseCase _registerUseCase = RegisterUseCase(_authRepo);
  final RefreshAccessTokenUseCase _refreshAccessTokenUseCase =
      RefreshAccessTokenUseCase(_authRepo);
  final LogoutUseCase _logoutUseCase = LogoutUseCase(_authRepo);
  final VerifyTokenUseCase _verifyTokenUseCase = VerifyTokenUseCase(_authRepo);

  final AccountCubit _accountCubit = AccountCubit();

  Future<void> _onAppStarted() async {
    final String accountId = await getAccountId();
    final bool isValidAccessToken = await _verifyTokenUseCase.execute();

    if (accountId.isNotEmpty && isValidAccessToken) {
      final String accessToken = await getAccessToken();

      SocketService().connectSocket(accessToken);

      safeEmit(state.copyWith(
        newValue: Auth(
          isLoggedIn: true,
          accountId: accountId,
        ),
        status: StateStatus.success,
      ));
    }
  }

  Future<void> _getDeviceToken() async {
    String? token = await FirebaseMessaging.instance.getToken();

    if (token != null && currentAccountId.isNotEmpty) {
      _accountCubit.updateAccountDeviceToken(
        token,
        currentAccountId,
      );
    }
  }

  Future<void> login(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      safeEmit(state.copyWith(
        status: StateStatus.error,
        message: AppStrings.emailAndPasswordCanNotBeEmpty,
      ));
    } else {
      safeEmit(state.copyWith(
        status: StateStatus.loading,
      ));

      try {
        await _loginUseCase.execute(email, password);

        final String accessToken = await getAccessToken();
        final Map<String, dynamic> userData =
            AppUtils.extractUserData(accessToken);
        final User? user = await _userRepo.getById(userData['userId']);

        if (user?.accountId?.isNotEmpty == true) {
          saveAccountId(user!.accountId!);

          if (Platform.isIOS) {
            NotificationSettings notificationSettings =
                await FirebaseMessaging.instance.requestPermission(
              alert: true,
              announcement: false,
              badge: true,
              carPlay: false,
              criticalAlert: false,
              sound: true,
              provisional: false,
            );

            if (notificationSettings.alert ==
                    AppleNotificationSetting.enabled &&
                notificationSettings.sound ==
                    AppleNotificationSetting.enabled &&
                notificationSettings.badge ==
                    AppleNotificationSetting.enabled) {
              // await _getToken();
            }
          } else {
            await _getDeviceToken();
          }

          final Auth newAuthState = Auth(
            isLoggedIn: true,
            accountId: user.accountId,
            role: userData['role'] == 'admin' ? Role.admin : Role.user,
          );

          safeEmit(state.copyWith(
            newValue: newAuthState,
            status: StateStatus.success,
          ));

          SocketService().connectSocket(accessToken);
        } else {
          safeEmit(state.copyWith(
            status: StateStatus.error,
            message:
                '${AppStrings.canNotLogin}. ${AppStrings.somethingWentWrong}',
          ));
        }
      } catch (error) {
        safeEmit(state.copyWith(
          status: StateStatus.error,
          message:
              '${AppStrings.canNotLogin}. ${AppStrings.somethingWentWrong}',
        ));
      }
    }
  }

  Future<void> register(
    String email,
    String password,
    String confirmPassword,
  ) async {
    if (password != confirmPassword) {
      safeEmit(state.copyWith(
        status: StateStatus.error,
        message: AppStrings.confirmPasswordDoesNotMatch,
      ));
    } else {
      try {
        await _registerUseCase.execute(email, password, confirmPassword);

        final String accessToken = await getAccessToken();
        final Map<String, dynamic> userData =
            AppUtils.extractUserData(accessToken);

        final Auth newAuthState = Auth(
          isLoggedIn: true,
          role: userData['role'] == 'admin' ? Role.admin : Role.user,
        );

        safeEmit(state.copyWith(
          newValue: newAuthState,
          status: StateStatus.success,
        ));
      } catch (error) {
        safeEmit(state.copyWith(
          status: StateStatus.error,
          message: error.toString(),
        ));
      }
    }
  }

  Future<void> refreshAccessToken(String refreshToken) async {
    safeEmit(state.copyWith(
      status: StateStatus.loading,
    ));
    try {
      await _refreshAccessTokenUseCase.execute(refreshToken);

      safeEmit(state.copyWith(
        newValue: state.value.copyWith(
          isLoggedIn: true,
          accountId: currentAccountId,
        ),
        status: StateStatus.success,
      ));
    } catch (error) {
      safeEmit(state.copyWith(
        newValue: const Auth(),
        status: StateStatus.error,
        message: error.toString(),
      ));
    }
  }

  Future<void> logout() async {
    safeEmit(state.copyWith(
      status: StateStatus.loading,
    ));
    try {
      await _logoutUseCase.execute();

      safeEmit(state.copyWith(
        newValue: const Auth(),
        status: StateStatus.success,
      ));
    } catch (error) {
      safeEmit(state.copyWith(
        status: StateStatus.error,
        message: error.toString(),
      ));
    }
  }
}
