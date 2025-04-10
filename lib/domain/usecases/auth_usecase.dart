import 'package:mima_flutter/data/repositories/auth_repo.dart';
import 'package:mima_flutter/domain/entities/user.dart';

class LoginUseCase {
  const LoginUseCase(this._authRepo);

  final AuthRepo _authRepo;

  Future<void> execute(String email, String password) async {
    await _authRepo.login(email, password);
  }
}

class RegisterUseCase {
  const RegisterUseCase(this._authRepo);

  final AuthRepo _authRepo;

  Future<User?> execute(
      String email, String password, String confirmPassword) async {
    return await _authRepo.register(email, password, confirmPassword);
  }
}

class RefreshAccessTokenUseCase {
  const RefreshAccessTokenUseCase(this._authRepo);

  final AuthRepo _authRepo;

  Future<void> execute(String refreshToken) async {
    await _authRepo.refreshAccessToken(refreshToken);
  }
}

class LogoutUseCase {
  const LogoutUseCase(this._authRepo);

  final AuthRepo _authRepo;

  Future<void> execute() async {
    await _authRepo.logout();
  }
}
