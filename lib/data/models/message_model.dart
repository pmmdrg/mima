import 'package:mima_flutter/domain/entities/message.dart';

class MessageModel {
  MessageModel(
    this._id,
    this._roomId,
    this._from,
    this._to,
    this._text,
    this._files,
    this._seenUsers,
    this._createdAt,
  );

  MessageModel.fromJson(Map<String, dynamic> json) {
    _id = json['_id'] ?? '';
    _roomId = json['roomId'] ?? '';
    _from = json['from'] ?? '';
    _to = json['to'] ?? '';
    _text = json['text'] ?? '';
    _files = json['files']?.isNotEmpty
        ? json['files']?.map((file) => file.toString()).toList()
        : <String>[];
    _seenUsers = json['seenUsers']?.isNotEmpty
        ? json['seenUsers']?.map((user) => user.toString()).toList()
        : <String>[];
    _createdAt = json['createdAt'] != null
        ? DateTime.tryParse(json['createdAt']) ?? DateTime.now()
        : DateTime.now();
  }

  MessageModel.fromEntity(Message entity) {
    _id = entity.id;
    _seenUsers = entity.seenUsers;
    _from = entity.from;
    _to = entity.to;
    _text = entity.text;
    _files = entity.files;
    _roomId = entity.roomId;
    _createdAt = entity.createdAt;
  }

  String? _id;
  String? _roomId;
  String? _from;
  String? _to;
  String? _text;
  List<String>? _files;
  List<String>? _seenUsers;
  DateTime? _createdAt;

  String get id => _id ?? '';

  String get roomId => _roomId ?? '';

  String get from => _from ?? '';

  String get to => _to ?? '';

  String get text => _text ?? '';

  List<String> get files => _files ?? [];

  List<String> get seenUsers => _seenUsers ?? [];

  DateTime get createdAt => _createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'roomId': _roomId,
        'from': _from,
        'to': _to,
        'text': _text,
        'files': _files,
      };

  Message toEntity() => Message(
        id: id,
        roomId: roomId,
        from: from,
        to: to,
        text: text,
        files: files,
        seenUsers: seenUsers,
        createdAt: createdAt,
      );
}
