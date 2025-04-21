import 'package:equatable/equatable.dart';
import 'package:mima_flutter/core/constants/other_constants.dart';

class Auth extends Equatable {
  const Auth({
    this.isLoggedIn = false,
    this.accountId = '',
    this.role = Role.user,
  });

  final bool isLoggedIn;
  final String accountId;
  final Role role;

  Auth copyWith({
    bool? isLoggedIn,
    String? accountId,
    Role? role,
    bool? isRememberEmail,
  }) {
    return Auth(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      accountId: accountId ?? this.accountId,
      role: role ?? this.role,
    );
  }

  @override
  List<Object?> get props => [isLoggedIn, accountId, role];
}
