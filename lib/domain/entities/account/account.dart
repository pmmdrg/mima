import 'package:equatable/equatable.dart';

class Account extends Equatable {
  const Account({
    this.accountId,
    this.username,
    this.displayName,
    this.avatarUrl,
    this.biography,
  });

  final String? accountId;
  final String? username;
  final String? displayName;
  final String? avatarUrl;
  final String? biography;

  @override
  List<Object?> get props => [
        accountId,
        username,
        displayName,
        avatarUrl,
        biography,
      ];
}
