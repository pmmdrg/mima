import 'package:mima_flutter/models/account_model.dart';

class PostModel {
  PostModel({
    this.postId,
    this.account,
    this.content,
    this.imageUrl,
    this.likeCount,
    this.commentCount,
    this.repostCount,
  });

  int? postId;
  AccountModel? account;
  String? content;
  String? imageUrl;
  int? likeCount;
  int? commentCount;
  int? repostCount;

  factory PostModel.fromJson(Map<String, dynamic> json) => PostModel(
        postId: json['postId'],
        account: AccountModel.fromJson(json['account']),
        content: json['content'],
        imageUrl: json['imageUrl'],
        likeCount: json['likeCount'],
        commentCount: json['commentCount'],
        repostCount: json['repostCount'],
      );

  Map<String, dynamic> toJson() => {
        'postId': postId,
        'account': account?.toJson(),
        'content': content,
        'imageUrl': imageUrl,
        'likeCount': likeCount,
        'commentCount': commentCount,
        'repostCount': repostCount,
      };
}
