import 'package:mima_flutter/data/models/account_model.dart';
import 'package:mima_flutter/domain/entities/account/account.dart';
import 'package:mima_flutter/domain/entities/post/post.dart';

class PostModel {
  PostModel(
    this._postId,
    this._account,
    this._content,
    this._imageUrl,
    this._accountLikeds,
    this._accountCommenteds,
    this._accountReposteds,
    this._createdAt,
  );

  PostModel.fromJson(Map<String, dynamic> json) {
    _postId = json['_id'];
    _account = json['accountId'] != null
        ? AccountModel.fromJson(json['accountId']).toEntity()
        : null;
    _content = json['content'];
    _imageUrl = json['imageUrl'];
    _accountLikeds = json['_accountLikedIds']
        ?.map<Account>((account) => AccountModel.fromJson(account).toEntity())
        .toList();
    _accountCommenteds = json[' _accountCommentedIds']
        ?.map<Account>((account) => AccountModel.fromJson(account).toEntity())
        .toList();
    _accountReposteds = json['_accountRepostedIds ']
        ?.map<Account>((account) => AccountModel.fromJson(account).toEntity())
        .toList();
    _createdAt = DateTime.tryParse(json['createdAt'] ?? '');
  }

  PostModel.fromEntity(Post entity) {
    _postId = entity.postId;
    _account = entity.account;
    _content = entity.content;
    _imageUrl = entity.imageUrl;
    _accountLikeds = entity.accountLikeds;
    _accountCommenteds = entity.accountCommenteds;
    _accountReposteds = entity.accountReposteds;
    _createdAt = entity.createdAt;
  }

  String? _postId;
  Account? _account;
  String? _content;
  String? _imageUrl;
  List<Account>? _accountLikeds;
  List<Account>? _accountCommenteds;
  List<Account>? _accountReposteds;
  DateTime? _createdAt;

  Map<String, dynamic> toJson() => {
        'accountId': _account?.accountId,
        'content': _content,
        'imageUrl': _imageUrl,
        'accountLikedIds ': _accountLikeds
            ?.map((account) => AccountModel.fromEntity(account).toJson())
            .toList(),
        'accountCommentedIds': _accountCommenteds
            ?.map((account) => AccountModel.fromEntity(account).toJson())
            .toList(),
        'accountRepostedIds': _accountReposteds
            ?.map((account) => AccountModel.fromEntity(account).toJson())
            .toList(),
      };

  Post toEntity() => Post(
        postId: _postId,
        account: _account,
        content: _content,
        imageUrl: _imageUrl,
        accountLikeds: _accountLikeds,
        accountCommenteds: _accountCommenteds,
        accountReposteds: _accountReposteds,
        createdAt: _createdAt,
      );
}
