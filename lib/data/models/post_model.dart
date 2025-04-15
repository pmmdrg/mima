import 'package:mima_flutter/data/models/account_model.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/domain/entities/post.dart';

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
            ?.map((account) => AccountModel.fromJson(account).toEntity())
            .toList()
        : <Account>[];
    _listComment = json['listComment']?.isNotEmpty
        ? json['listComment']
            ?.map((account) => AccountModel.fromJson(account).toEntity())
            .toList()
        : <Account>[];
    _listRepost = json['listRepost']?.isNotEmpty
        ? json['listRepost']
            ?.map((account) => AccountModel.fromJson(account).toEntity())
            .toList()
        : <Account>[];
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
    _listLike = List<Account>.from(entity.listLike);
    _listComment = List<Account>.from(entity.listComment);
    _listRepost = List<Account>.from(entity.listRepost);
    _createdAt = entity.createdAt;
  }

  String? _postId;
  String? _userId;
  Account? _account;
  String? _content;
  String? _imageUrl;
  List<Account>? _listLike;
  List<Account>? _listComment;
  List<Account>? _listRepost;
  DateTime? _createdAt;

  String get postId => _postId ?? '';

  String get userId => _userId ?? '';

  Account get account =>
      _account ??
      const Account(accountId: '', userId: '', avatarUrl: '', biography: '');

  String get content => _content ?? '';

  String get imageUrl => _imageUrl ?? '';

  List<Account> get listLike => _listLike ?? <Account>[];

  List<Account> get listComment => _listComment ?? <Account>[];

  List<Account> get listRepost => _listRepost ?? <Account>[];

  DateTime get createdAt => _createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'userId': _userId,
        'account': _account?.accountId,
        'content': _content,
        'imageUrl': _imageUrl,
        'listLike': _listLike != null
            ? _listLike!
                .map((account) => AccountModel.fromEntity(account).toJson())
                .toList()
            : [],
        'listComment': _listComment != null
            ? _listComment!
                .map((account) => AccountModel.fromEntity(account).toJson())
                .toList()
            : [],
        'listRepost': _listRepost != null
            ? _listRepost!
                .map((account) => AccountModel.fromEntity(account).toJson())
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
