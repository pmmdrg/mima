import 'package:mima_flutter/data/repositories/auth_repo.dart';
import 'package:mima_flutter/domain/entities/user.dart';

class LoginUseCase {
  const LoginUseCase(this.authRepo);

  final AuthRepo authRepo;

  Future<void> execute(String email, String password) async {
    await authRepo.login(email, password);
  }
}

class RegisterUseCase {
  const RegisterUseCase(this.authRepo);

  final AuthRepo authRepo;

  Future<User?> execute(
      String email, String password, String confirmPassword) async {
    return await authRepo.register(email, password, confirmPassword);
  }
}

class RefreshAccessTokenUseCase {
  const RefreshAccessTokenUseCase(this.authRepo);

  final AuthRepo authRepo;

  Future<void> execute(String refreshToken) async {
    await authRepo.refreshAccessToken(refreshToken);
  }
}

class LogoutUseCase {
  const LogoutUseCase(this.authRepo);

  final AuthRepo authRepo;

  Future<void> execute() async {
    await authRepo.logout();
  }
}
