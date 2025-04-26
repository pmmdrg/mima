import 'package:equatable/equatable.dart';
import 'package:mima_flutter/domain/entities/account/account.dart';

class Message extends Equatable {
  const Message({
    this.messageId,
    this.tempMessageId,
    this.roomId,
    this.sender,
    this.mentions,
    this.text,
    this.files,
    this.accountSeens,
    this.createdAt,
  });

  final String? messageId;
  final String? tempMessageId;
  final String? roomId;
  final Account? sender;
  final List<Account>? mentions;
  final String? text;
  final List<String>? files;
  final List<Account>? accountSeens;
  final DateTime? createdAt;

  @override
  List<Object?> get props => [
        tempMessageId,
        messageId,
        roomId,
        sender,
        mentions,
        text,
        files,
        accountSeens,
        createdAt
      ];
}
