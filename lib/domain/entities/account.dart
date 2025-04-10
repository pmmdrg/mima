import 'package:equatable/equatable.dart';

class Account extends Equatable {
  const Account({
    required this.accountId,
    required this.userId,
    this.username = 'unknown.user',
    this.displayName = 'Unknown User',
    required this.avatarUrl,
    required this.biography,
  });

  final String accountId;
  final String userId;
  final String username;
  final String displayName;
  final String avatarUrl;
  final String biography;

  @override
  List<Object?> get props => [
        accountId,
        userId,
        username,
        displayName,
        avatarUrl,
        biography,
      ];
}
