import 'package:equatable/equatable.dart';

class Message extends Equatable {
  const Message({
    this.id,
    required this.roomId,
    required this.from,
    required this.to,
    required this.text,
    this.files = const [],
    this.seenUsers = const [],
    required this.createdAt,
  });

  final String? id;
  final String roomId;
  final String from;
  final String to;
  final String text;
  final List<String> files;
  final List<String> seenUsers;
  final DateTime createdAt;

  @override
  List<Object?> get props =>
      [id, roomId, from, to, text, files, seenUsers, createdAt];
}
