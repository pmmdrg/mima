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

  @override
  List<Object?> get props => [userId, email, password, accountId, role];
}
