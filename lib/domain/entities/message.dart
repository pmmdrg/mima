import 'package:equatable/equatable.dart';

class Message extends Equatable {
  const Message({
    required this.from,
    required this.to,
    required this.text,
    this.files = const [],
    required this.createdAt,
  });

  final String from;
  final String to;
  final String text;
  final List<String> files;
  final DateTime createdAt;

  @override
  List<Object?> get props => [from, to, text, files, createdAt];
}
