import 'package:mima_flutter/data/models/account_model.dart';
import 'package:mima_flutter/domain/entities/account/account.dart';
import 'package:mima_flutter/domain/entities/message/message.dart';

class MessageModel {
  MessageModel(
    this._tempMessageId,
    this._messageId,
    this._roomId,
    this._sender,
    this._mentions,
    this._text,
    this._files,
    this._accountSeens,
    this._createdAt,
  );

  MessageModel.fromJson(Map<String, dynamic> json) {
    _messageId = json['_id'];
    _tempMessageId = json['tempMessageId'];
    _roomId = json['roomId'];
    _sender = json['senderId'] != null
        ? AccountModel.fromJson(json['senderId']).toEntity()
        : null;
    _mentions = json['mentionIds']
        ?.map<Account>((account) => AccountModel.fromJson(account).toEntity())
        .toList();
    _text = json['text'] ?? '';
    _files = json['files']?.map<String>((file) => file.toString()).toList();
    _accountSeens = json['accountSeenIds']
        ?.map<Account>((account) => AccountModel.fromJson(account).toEntity())
        .toList();
    _createdAt = DateTime.tryParse(json['createdAt'] ?? '');
  }

  MessageModel.fromEntity(Message entity) {
    _messageId = entity.messageId;
    _tempMessageId = entity.tempMessageId;
    _accountSeens = entity.accountSeens;
    _sender = entity.sender;
    _mentions = entity.mentions;
    _text = entity.text;
    _files = entity.files;
    _roomId = entity.roomId;
    _createdAt = entity.createdAt;
  }

  String? _tempMessageId;
  String? _messageId;
  String? _roomId;
  Account? _sender;
  List<Account>? _mentions;
  String? _text;
  List<String>? _files;
  List<Account>? _accountSeens;
  DateTime? _createdAt;

  Map<String, dynamic> toJson() => {
        'tempMessageId': _tempMessageId,
        'roomId': _roomId,
        'senderId': _sender?.accountId,
        'mentionIds': _mentions?.map((account) => account.accountId).toList(),
        'text': _text,
        'files': _files,
        'accountSeenIds':
            _accountSeens?.map((account) => account.accountId).toList(),
      };

  Message toEntity() => Message(
        tempMessageId: _tempMessageId,
        messageId: _messageId,
        roomId: _roomId,
        sender: _sender,
        mentions: _mentions,
        text: _text,
        files: _files,
        accountSeens: _accountSeens,
        createdAt: _createdAt,
      );
}
