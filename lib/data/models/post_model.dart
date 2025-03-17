import 'package:mima_flutter/data/models/account_model.dart';
import 'package:mima_flutter/presentation/widgets/mima_post/post_card.dart';

class PostModel {
  PostModel({
    this.postId,
    this.account,
    this.content,
    this.imageUrl,
    this.likeCount,
    this.listLike,
    this.commentCount,
    this.listComment,
    this.repostCount,
    this.listRepost,
  });

  int? postId;
  AccountModel? account;
  String? content;
  String? imageUrl;
  int? likeCount;
  List<User>? listLike;
  int? commentCount;
  List<User>? listComment;
  int? repostCount;
  List<User>? listRepost;

  factory PostModel.fromJson(Map<String, dynamic> json) => PostModel(
        postId: json['postId'],
        account: AccountModel.fromJson(json['account']),
        content: json['content'],
        imageUrl: json['imageUrl'],
        likeCount: json['likeCount'],
        listLike: json['listLike'],
        commentCount: json['commentCount'],
        listComment: json['listComment'],
        repostCount: json['repostCount'],
        listRepost: json['listRepost'],
      );

  Map<String, dynamic> toJson() => {
        'postId': postId,
        'account': account?.toJson(),
        'content': content,
        'imageUrl': imageUrl,
        'likeCount': likeCount,
        'listLike': listLike?.map((user) => user.toJson()).toList(),
        'commentCount': commentCount,
        'listComment': listComment?.map((user) => user.toJson()).toList(),
        'repostCount': repostCount,
        'listRepost': listRepost?.map((user) => user.toJson()).toList(),
      };
}
