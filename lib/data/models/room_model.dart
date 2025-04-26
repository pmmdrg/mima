import 'package:mima_flutter/core/constants/other_constants.dart';
import 'package:mima_flutter/data/models/account_model.dart';
import 'package:mima_flutter/data/models/message_model.dart';
import 'package:mima_flutter/domain/entities/account/account.dart';
import 'package:mima_flutter/domain/entities/message/message.dart';
import 'package:mima_flutter/domain/entities/room/room.dart';

class RoomModel {
  RoomModel(
    this._roomId,
    this._roomName,
    this._members,
    this._type,
    this._avatarUrl,
    this._createdBy,
    this._lastMessage,
    this._createdAt,
  );

  RoomModel.fromJson(Map<String, dynamic> json) {
    _roomId = json['_id'];
    _roomName = json['roomName'];
    _members = json['memberIds']
        ?.map<Account>((member) => AccountModel.fromJson(member).toEntity())
        .toList();
    _type = json['type'] == 'group'
        ? RoomType.group
        : json['type'] == 'personal'
            ? RoomType.personal
            : null;
    _avatarUrl = json['avatarUrl'];
    _createdBy = json['createdBy'] != null
        ? AccountModel.fromJson(json['createdBy']).toEntity()
        : null;
    _lastMessage = json['lastMessageId'] != null
        ? MessageModel.fromJson(json['lastMessageId']).toEntity()
        : null;
    _createdAt = DateTime.tryParse(json['createdAt'] ?? '');
  }

  RoomModel.fromEntity(Room entity) {
    _roomId = entity.roomId;
    _roomName = entity.roomName;
    _members = entity.members;
    _type = entity.type;
    _avatarUrl = entity.avatarUrl;
    _createdBy = entity.createdBy;
    _lastMessage = entity.lastMessage;
    _createdAt = entity.createdAt;
  }

  String? _roomId;
  String? _roomName;
  List<Account>? _members;
  RoomType? _type;
  String? _avatarUrl;
  Account? _createdBy;
  Message? _lastMessage;
  DateTime? _createdAt;

  Map<String, dynamic> toJson() => {
        'roomName': _roomName,
        'memberIds': _members
            ?.map((account) => AccountModel.fromEntity(account).toJson())
            .toList(),
        'type': _type == RoomType.group ? 'group' : 'personal',
        'avatarUrl': _avatarUrl,
        'createdBy': _createdBy?.accountId,
        'lastMessageId': _lastMessage?.messageId,
      };

  Room toEntity() => Room(
        roomId: _roomId,
        roomName: _roomName,
        members: _members,
        type: _type,
        avatarUrl: _avatarUrl,
        createdBy: _createdBy,
        createdAt: _createdAt,
        lastMessage: _lastMessage,
      );
}
