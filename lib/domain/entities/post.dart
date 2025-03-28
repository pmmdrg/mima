import 'package:equatable/equatable.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/domain/entities/user.dart';

class Post extends Equatable {
  const Post({
    required this.postId,
    required this.account,
    required this.content,
    required this.imageUrl,
    required this.likeCount,
    this.listLike = const [],
    required this.commentCount,
    this.listComment = const [],
    required this.repostCount,
    this.listRepost = const [],
  });

  final String postId;
  final Account account;
  final String content;
  final String imageUrl;
  final int likeCount;
  final List<User> listLike;
  final int commentCount;
  final List<User> listComment;
  final int repostCount;
  final List<User> listRepost;

  @override
  List<Object?> get props => [
        postId,
        account,
        content,
        imageUrl,
        likeCount,
        listLike,
        commentCount,
        listComment,
        repostCount,
        listRepost,
      ];
}
