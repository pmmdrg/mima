import 'package:equatable/equatable.dart';
import 'package:mima_flutter/domain/entities/message.dart';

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

class ChattedAccount extends Equatable {
  const ChattedAccount({
    required this.account,
    required this.lastMessage,
  });

  final Account account;
  final Message lastMessage;

  @override
  List<Object?> get props => [account, lastMessage];
}
