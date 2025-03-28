import 'package:equatable/equatable.dart';

class User extends Equatable {
  const User({
    required this.userId,
    required this.email,
    required this.dateOfBirth,
  });

  final String userId;
  final String email;
  final String dateOfBirth;

  @override
  List<Object?> get props => [userId, email, dateOfBirth];
}
