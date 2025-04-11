import 'package:mima_flutter/domain/entities/message.dart';

class MessageModel {
  MessageModel(
    this._from,
    this._to,
    this._text,
    this._files,
    this._createdAt,
  );

  MessageModel.fromJson(Map<String, dynamic> json) {
    _from = json['from'] ?? '';
    _to = json['to'] ?? '';
    _text = json['text'] ?? '';
    _files = json['files']?.isNotEmpty
        ? json['files']?.map((file) => file.toString()).toList()
        : <String>[];
    _createdAt = json['createdAt'] != null
        ? DateTime.tryParse(json['createdAt']) ?? DateTime.now()
        : DateTime.now();
  }

  MessageModel.fromEntity(Message entity) {
    _from = entity.from;
    _to = entity.to;
    _text = entity.text;
    _files = entity.files;
    _createdAt = entity.createdAt;
  }

  String? _from;
  String? _to;
  String? _text;
  List<String>? _files;
  DateTime? _createdAt;

  String get from => _from ?? '';

  String get to => _to ?? '';

  String get text => _text ?? '';

  List<String> get files => _files ?? [];

  DateTime get createdAt => _createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'to': _to,
        'text': _text,
        'files': _files,
      };

  Message toEntity() => Message(
        from: from,
        to: to,
        text: text,
        files: files,
        createdAt: createdAt,
      );
}
