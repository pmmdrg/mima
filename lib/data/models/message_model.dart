import 'package:mima_flutter/data/models/account_model.dart';
import 'package:mima_flutter/data/models/room_model.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/domain/entities/message.dart';
import 'package:mima_flutter/domain/entities/room.dart';

class MessageModel {
  MessageModel(
    this._tempMessageId,
    this._messageId,
    this._room,
    this._sender,
    this._mentions,
    this._text,
    this._files,
    this._accountSeens,
    this._createdAt,
  );

  MessageModel.fromJson(Map<String, dynamic> json) {
    _messageId = json['_id'] ?? '';
    _tempMessageId = json['tempMessageId'] ?? '';
    _room = RoomModel.fromJson(json['roomId']).toEntity();
    _sender = AccountModel.fromJson(json['senderId']).toEntity();
    _mentions = json['mentionIds']?.isNotEmpty
        ? json['mentionIds']
            .map((account) => AccountModel.fromJson(account).toEntity())
            .toList()
        : <Account>[];
    _text = json['text'] ?? '';
    _files = json['files']?.isNotEmpty
        ? json['files']?.map((file) => file.toString()).toList()
        : <String>[];
    _accountSeens = json['accountSeenIds']?.isNotEmpty
        ? json['accountSeenIds']
            ?.map((account) => AccountModel.fromJson(account).toEntity())
            .toList()
        : <Account>[];
    _createdAt = json['createdAt'] != null
        ? DateTime.tryParse(json['createdAt']) ?? DateTime.now()
        : DateTime.now();
  }

  MessageModel.fromEntity(Message entity) {
    _messageId = entity.messageId;
    _tempMessageId = entity.tempMessageId;
    _accountSeens = entity.accountSeens;
    _sender = entity.sender;
    _mentions = List<Account>.from(entity.mentions);
    _text = entity.text;
    _files = entity.files;
    _room = entity.room;
    _createdAt = entity.createdAt;
  }

  String? _tempMessageId;
  String? _messageId;
  Room? _room;
  Account? _sender;
  List<Account>? _mentions;
  String? _text;
  List<String>? _files;
  List<Account>? _accountSeens;
  DateTime? _createdAt;

  String get tempMessageId => _tempMessageId ?? '';

  String get messageId => _messageId ?? '';

  Room get room =>
      _room ??
      Room(
        roomId: '',
        roomName: '',
        type: '',
        avatarUrl: '',
        createdBy: const Account(accountId: '', avatarUrl: '', biography: ''),
        createdAt: DateTime.now(),
        lastMessage: null,
      );

  Account get sender =>
      _sender ?? const Account(accountId: '', avatarUrl: '', biography: '');

  List<Account> get mentions => _mentions ?? [];

  String get text => _text ?? '';

  List<String> get files => _files ?? [];

  List<Account> get accountSeens => _accountSeens ?? [];

  DateTime get createdAt => _createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'tempMessageId': _tempMessageId,
        'roomId': _room?.roomId,
        'senderId': _sender?.accountId,
        'mentionIds': _mentions?.isNotEmpty == true
            ? _mentions!.map((account) => account.accountId).toList()
            : [],
        'text': _text,
        'files': _files,
        'accountSeenIds': _accountSeens?.isNotEmpty == true
            ? _accountSeens!.map((account) => account.accountId).toList()
            : [],
      };

  Message toEntity() => Message(
        tempMessageId: tempMessageId,
        messageId: messageId,
        room: room,
        sender: sender,
        mentions: mentions,
        text: text,
        files: files,
        accountSeens: accountSeens,
        createdAt: createdAt,
      );
}
