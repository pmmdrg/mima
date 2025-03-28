import 'package:mima_flutter/data/models/account_model.dart';
import 'package:mima_flutter/data/models/user_model.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/domain/entities/post.dart';
import 'package:mima_flutter/domain/entities/user.dart';

class PostModel {
  PostModel(
    this._postId,
    this._account,
    this._content,
    this._imageUrl,
    this._listLike,
    this._listComment,
    this._listRepost,
  );

  PostModel.fromJson(Map<String, dynamic> json) {
    _postId = json['postId'] ?? '';
    _account = AccountModel.fromJson(json['account']).toEntity();
    _content = json['content'] ?? '';
    _imageUrl = json['imageUrl'] ?? '';
    _listLike = json['listLike'] ?? [];
    _listComment = json['listComment'] ?? [];
    _listRepost = json['listRepost'] ?? [];
  }

  PostModel.fromEntity(Post entity) {
    _postId = entity.postId;
    _account = entity.account;
    _content = entity.content;
    _imageUrl = entity.imageUrl;
    _listLike = List.from(entity.listLike);
    _listComment = List.from(entity.listComment);
    _listRepost = List.from(entity.listRepost);
  }

  String? _postId;
  Account? _account;
  String? _content;
  String? _imageUrl;
  List<User>? _listLike;
  List<User>? _listComment;
  List<User>? _listRepost;

  String get postId => _postId ?? '';

  Account get account =>
      _account ?? const Account(accountId: '', avatarUrl: '', biography: '');

  String get content => _content ?? '';

  String get imageUrl => _imageUrl ?? '';

  List<User> get listLike => _listLike ?? [];

  int get likeCount => listLike.length;

  List<User> get listComment => _listComment ?? [];

  int get commentCount => listComment.length;

  List<User> get listRepost => _listRepost ?? [];

  int get repostCount => listRepost.length;

  Map<String, dynamic> toJson() => {
        'postId': _postId,
        'account': AccountModel.fromEntity(_account ??
                const Account(
                  accountId: '',
                  avatarUrl: '',
                  biography: '',
                ))
            .toJson(),
        'content': _content,
        'imageUrl': _imageUrl,
        'listLike': _listLike != null
            ? _listLike!
                .map((user) => UserModel.fromEntity(user).toJson())
                .toList()
            : [],
        'listComment': _listComment != null
            ? _listComment!
                .map((user) => UserModel.fromEntity(user).toJson())
                .toList()
            : [],
        'listRepost': _listRepost != null
            ? _listRepost!
                .map((user) => UserModel.fromEntity(user).toJson())
                .toList()
            : [],
      };

  Post toEntity() => Post(
      postId: postId,
      account: account,
      content: content,
      imageUrl: imageUrl,
      likeCount: likeCount,
      commentCount: commentCount,
      repostCount: repostCount);
}
