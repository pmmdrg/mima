import 'package:equatable/equatable.dart';
import 'package:mima_flutter/domain/entities/account.dart';

class Room extends Equatable {
  const Room({
    required this.roomId,
    required this.roomName,
    this.members = const [],
    required this.type,
    required this.avatarUrl,
    required this.createdBy,
    required this.createdAt,
  });

  final String roomId;
  final String roomName;
  final List<Account> members;
  final String type;
  final String avatarUrl;
  final Account createdBy;
  final DateTime createdAt;

  int get memberCount => members.length;

  @override
  List<Object?> get props =>
      [roomId, roomName, members, type, avatarUrl, createdBy, createdAt];
}
