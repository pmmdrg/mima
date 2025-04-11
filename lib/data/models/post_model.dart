import 'package:mima_flutter/data/models/account_model.dart';
import 'package:mima_flutter/data/models/user_model.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/domain/entities/post.dart';
import 'package:mima_flutter/domain/entities/user.dart';

class PostModel {
  PostModel(
    this._postId,
    this._userId,
    this._account,
    this._content,
    this._imageUrl,
    this._listLike,
    this._listComment,
    this._listRepost,
    this._createdAt,
  );

  PostModel.fromJson(Map<String, dynamic> json) {
    _postId = json['_id'] ?? '';
    _userId = json['userId'] ?? '';
    _account = AccountModel.fromJson(json['account']).toEntity();
    _content = json['content'] ?? '';
    _imageUrl = json['imageUrl'] ?? '';
    _listLike = json['listLike']?.isNotEmpty
        ? json['listLike']
            ?.map((user) => UserModel.fromJson(user).toEntity())
            .toList()
        : <User>[];
    _listComment = json['listComment']?.isNotEmpty
        ? json['listComment']
            ?.map((user) => UserModel.fromJson(user).toEntity())
            .toList()
        : <User>[];
    _listRepost = json['listRepost']?.isNotEmpty
        ? json['listRepost']
            ?.map((user) => UserModel.fromJson(user).toEntity())
            .toList()
        : <User>[];
    _createdAt = json['createdAt'] != null
        ? DateTime.tryParse(json['createdAt']) ?? DateTime.now()
        : DateTime.now();
  }

  PostModel.fromEntity(Post entity) {
    _postId = entity.postId;
    _userId = entity.userId;
    _account = entity.account;
    _content = entity.content;
    _imageUrl = entity.imageUrl;
    _listLike = List<User>.from(entity.listLike);
    _listComment = List<User>.from(entity.listComment);
    _listRepost = List<User>.from(entity.listRepost);
    _createdAt = entity.createdAt;
  }

  String? _postId;
  String? _userId;
  Account? _account;
  String? _content;
  String? _imageUrl;
  List<User>? _listLike;
  List<User>? _listComment;
  List<User>? _listRepost;
  DateTime? _createdAt;

  String get postId => _postId ?? '';

  String get userId => _userId ?? '';

  Account get account =>
      _account ??
      const Account(accountId: '', userId: '', avatarUrl: '', biography: '');

  String get content => _content ?? '';

  String get imageUrl => _imageUrl ?? '';

  List<User> get listLike => _listLike ?? <User>[];

  List<User> get listComment => _listComment ?? <User>[];

  List<User> get listRepost => _listRepost ?? <User>[];

  DateTime get createdAt => _createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'userId': _userId,
        'account': _account?.accountId,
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
        userId: userId,
        account: account,
        content: content,
        imageUrl: imageUrl,
        listLike: listLike,
        listComment: listComment,
        listRepost: listRepost,
        createdAt: createdAt,
      );
}
