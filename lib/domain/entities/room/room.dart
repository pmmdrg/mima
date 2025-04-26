import 'package:collection/collection.dart';
import 'package:equatable/equatable.dart';
import 'package:mima_flutter/core/constants/other_constants.dart';
import 'package:mima_flutter/domain/entities/account/account.dart';
import 'package:mima_flutter/domain/entities/message/message.dart';

class Room extends Equatable {
  const Room({
    this.roomId = '',
    this.roomName = '',
    this.members = const [],
    this.type = RoomType.personal,
    this.avatarUrl = '',
    this.createdBy = const Account(),
    this.createdAt,
    this.lastMessage,
  });

  final String? roomId;
  final String? roomName;
  final List<Account>? members;
  final RoomType? type;
  final String? avatarUrl;
  final Account? createdBy;
  final DateTime? createdAt;
  final Message? lastMessage;

  int get memberCount => members?.length ?? 0;

  String? getConversationName(String selfAccountId) {
    if (type == RoomType.personal) {
      return members
          ?.firstWhereOrNull((member) => member.accountId != selfAccountId)
          ?.displayName;
    } else {
      return roomName;
    }
  }

  String? getConversationAvatarUrl(String selfAccountId) {
    if (type == RoomType.personal) {
      return members
          ?.firstWhereOrNull((member) => member.accountId != selfAccountId)
          ?.avatarUrl;
    } else {
      return avatarUrl;
    }
  }

  @override
  List<Object?> get props =>
      [roomId, roomName, members, type, avatarUrl, createdBy, createdAt];
}
