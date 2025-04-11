import 'package:equatable/equatable.dart';
import 'package:mima_flutter/core/constants/other_constants.dart';

class Auth extends Equatable {
  const Auth({
    this.isLoggedIn = false,
    this.userId = '',
    this.role = Role.user,
  });

  final bool isLoggedIn;
  final String userId;
  final Role role;

  Auth copyWith({
    bool? isLoggedIn,
    String? userId,
    Role? role,
    bool? isRememberEmail,
  }) {
    return Auth(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      userId: userId ?? this.userId,
      role: role ?? this.role,
    );
  }

  @override
  List<Object?> get props => [isLoggedIn, userId, role];
}
