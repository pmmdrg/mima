import 'package:equatable/equatable.dart';

class User extends Equatable {
  const User({
    required this.userId,
    required this.email,
    required this.password,
    required this.accountId,
    required this.role,
  });

  final String userId;
  final String email;
  final String password;
  final String accountId;
  final String role;

  User copyWith({
    String? userId,
    String? email,
    String? password,
    String? accountId,
    String? role,
  }) {
    return User(
      userId: userId ?? this.userId,
      email: email ?? this.email,
      password: password ?? this.password,
      accountId: accountId ?? this.accountId,
      role: role ?? this.role,
    );
  }

  @override
  List<Object?> get props => [userId, email, password, accountId, role];
}
