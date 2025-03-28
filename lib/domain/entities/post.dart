import 'package:equatable/equatable.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/domain/entities/user.dart';

class Post extends Equatable {
  const Post({
    required this.postId,
    required this.account,
    required this.content,
    required this.imageUrl,
    this.listLike = const [],
    this.listComment = const [],
    this.listRepost = const [],
  });

  final String postId;
  final Account account;
  final String content;
  final String imageUrl;
  final List<User> listLike;
  final List<User> listComment;
  final List<User> listRepost;

  int get likeCount => listLike.length;

  int get commentCount => listComment.length;

  int get repostCount => listRepost.length;

  @override
  List<Object?> get props => [
        postId,
        account,
        content,
        imageUrl,
        listLike,
        listComment,
        listRepost,
      ];
}
