import 'package:equatable/equatable.dart';
import 'package:mima_flutter/domain/entities/user.dart';

class Post extends Equatable {
  const Post({
    required this.postId,
    required this.userId,
    required this.username,
    required this.avatarUrl,
    required this.content,
    required this.imageUrl,
    this.listLike = const [],
    this.listComment = const [],
    this.listRepost = const [],
    required this.createdAt,
  });

  final String postId;
  final String userId;
  final String username;
  final String avatarUrl;
  final String content;
  final String imageUrl;
  final List<User> listLike;
  final List<User> listComment;
  final List<User> listRepost;
  final DateTime createdAt;

  int get likeCount => listLike.length;

  int get commentCount => listComment.length;

  int get repostCount => listRepost.length;

  @override
  List<Object?> get props => [
        postId,
        userId,
        username,
        avatarUrl,
        content,
        imageUrl,
        listLike,
        listComment,
        listRepost,
        createdAt
      ];
}
