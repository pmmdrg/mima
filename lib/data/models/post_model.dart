import 'package:mima_flutter/data/models/account_model.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/domain/entities/post.dart';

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
    _postId = json['_id'] ?? '';
    _account = AccountModel.fromJson(json['accountId']).toEntity();
    _content = json['content'] ?? '';
    _imageUrl = json['imageUrl'] ?? '';
    _accountLikeds = json['_accountLikedIds']?.isNotEmpty
        ? json['_accountLikedIds']
            ?.map<Account>(
                (account) => AccountModel.fromJson(account).toEntity())
            .toList()
        : <Account>[];
    _accountCommenteds = json[' _accountCommentedIds']?.isNotEmpty
        ? json[' _accountCommentedIds']
            ?.map<Account>(
                (account) => AccountModel.fromJson(account).toEntity())
            .toList()
        : <Account>[];
    _accountReposteds = json['_accountRepostedIds ']?.isNotEmpty
        ? json['_accountRepostedIds ']
            ?.map<Account>(
                (account) => AccountModel.fromJson(account).toEntity())
            .toList()
        : <Account>[];
    _createdAt = json['createdAt'] != null
        ? DateTime.tryParse(json['createdAt']) ?? DateTime.now()
        : DateTime.now();
  }

  PostModel.fromEntity(Post entity) {
    _postId = entity.postId;
    _account = entity.account;
    _content = entity.content;
    _imageUrl = entity.imageUrl;
    _accountLikeds = List<Account>.from(entity.accountLikeds);
    _accountCommenteds = List<Account>.from(entity.accountCommenteds);
    _accountReposteds = List<Account>.from(entity.accountReposteds);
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

  String get postId => _postId ?? '';

  Account get account => _account ?? const Account();

  String get content => _content ?? '';

  String get imageUrl => _imageUrl ?? '';

  List<Account> get accountLikeds => _accountLikeds ?? <Account>[];

  List<Account> get accountCommenteds => _accountCommenteds ?? <Account>[];

  List<Account> get accountReposteds => _accountReposteds ?? <Account>[];

  DateTime get createdAt => _createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'accountId': _account?.accountId,
        'content': _content,
        'imageUrl': _imageUrl,
        'accountLikedIds ': _accountLikeds != null
            ? _accountLikeds!
                .map((account) => AccountModel.fromEntity(account).toJson())
                .toList()
            : [],
        'accountCommentedIds': _accountCommenteds != null
            ? _accountCommenteds!
                .map((account) => AccountModel.fromEntity(account).toJson())
                .toList()
            : [],
        'accountRepostedIds': _accountReposteds != null
            ? _accountReposteds!
                .map((account) => AccountModel.fromEntity(account).toJson())
                .toList()
            : [],
      };

  Post toEntity() => Post(
        postId: postId,
        account: account,
        content: content,
        imageUrl: imageUrl,
        accountLikeds: accountLikeds,
        accountCommenteds: accountCommenteds,
        accountReposteds: accountReposteds,
        createdAt: createdAt,
      );
}
