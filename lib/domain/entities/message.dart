import 'package:equatable/equatable.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/domain/entities/room.dart';

class Message extends Equatable {
  const Message({
    this.messageId = '',
    this.tempMessageId = '',
    required this.room,
    this.sender = const Account(),
    this.mentions = const [],
    this.text = '',
    this.files = const [],
    this.accountSeens = const [],
    required this.createdAt,
  });

  final String messageId;
  final String tempMessageId;
  final Room room;
  final Account sender;
  final List<Account> mentions;
  final String text;
  final List<String> files;
  final List<Account> accountSeens;
  final DateTime createdAt;

  @override
  List<Object?> get props => [
        tempMessageId,
        messageId,
        room,
        sender,
        mentions,
        text,
        files,
        accountSeens,
        createdAt
      ];
}
