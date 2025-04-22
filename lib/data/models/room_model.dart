import 'package:mima_flutter/core/constants/other_constants.dart';
import 'package:mima_flutter/data/models/account_model.dart';
import 'package:mima_flutter/data/models/message_model.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/domain/entities/message.dart';
import 'package:mima_flutter/domain/entities/room.dart';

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
    _roomId = json['_id'] ?? '';
    _roomName = json['roomName'] ?? '';
    _members = json['memberIds']?.isNotEmpty
        ? json['memberIds']
            .map<Account>((member) => AccountModel.fromJson(member).toEntity())
            .toList()
        : <Account>[];
    _type = json['type'] == 'group' ? RoomType.group : RoomType.personal;
    _avatarUrl = json['avatarUrl'] ?? '';
    _createdBy = AccountModel.fromJson(json['createdBy']).toEntity();
    _lastMessage = json['lastMessageId'] == null
        ? null
        : MessageModel.fromJson(json['lastMessageId']).toEntity();
    _createdAt = json['createdAt'] != null
        ? DateTime.tryParse(json['createdAt']) ?? DateTime.now()
        : DateTime.now();
  }

  RoomModel.fromEntity(Room entity) {
    _roomId = entity.roomId;
    _roomName = entity.roomName;
    _members = List<Account>.from(entity.members);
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

  String get roomId => _roomId ?? '';

  String get roomName => _roomName ?? '';

  List<Account> get members => _members ?? <Account>[];

  RoomType get type => _type ?? RoomType.personal;

  String get avatarUrl => _avatarUrl ?? '';

  Account get createdBy => _createdBy ?? const Account();

  Message? get lastMessage => _lastMessage;

  DateTime get createdAt => _createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'roomName': _roomName,
        'memberIds': _members != null
            ? _members!
                .map((account) => AccountModel.fromEntity(account).toJson())
                .toList()
            : [],
        'type': _type == RoomType.group ? 'group' : 'personal',
        'avatarUrl': _avatarUrl,
        'createdBy': _createdBy?.accountId,
        'lastMessageId': _lastMessage?.messageId,
      };

  Room toEntity() => Room(
        roomId: roomId,
        roomName: roomName,
        members: members,
        type: type,
        avatarUrl: avatarUrl,
        createdBy: createdBy,
        createdAt: createdAt,
        lastMessage: lastMessage,
      );
}
