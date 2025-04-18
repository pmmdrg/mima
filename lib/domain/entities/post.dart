import 'package:equatable/equatable.dart';
import 'package:mima_flutter/domain/entities/account.dart';

class Post extends Equatable {
  const Post({
    required this.postId,
    required this.account,
    required this.content,
    required this.imageUrl,
    this.accountLikeds = const [],
    this.accountCommenteds = const [],
    this.accountReposteds = const [],
    required this.createdAt,
  });

  final String postId;
  final Account account;
  final String content;
  final String imageUrl;
  final List<Account> accountLikeds;
  final List<Account> accountCommenteds;
  final List<Account> accountReposteds;
  final DateTime createdAt;

  int get likeCount => accountLikeds.length;

  int get commentCount => accountCommenteds.length;

  int get repostCount => accountReposteds.length;

  @override
  List<Object?> get props => [
        postId,
        account,
        content,
        imageUrl,
        accountLikeds,
        accountCommenteds,
        accountReposteds,
        createdAt
      ];
}
