import 'package:equatable/equatable.dart';

class Account extends Equatable {
  const Account({
    this.accountId,
    this.username,
    this.displayName,
    this.avatarUrl,
    this.biography,
    this.deviceTokens,
  });

  final String? accountId;
  final String? username;
  final String? displayName;
  final String? avatarUrl;
  final String? biography;
  final List<String>? deviceTokens;

  @override
  List<Object?> get props =>
      [accountId, username, displayName, avatarUrl, biography, deviceTokens];
}
