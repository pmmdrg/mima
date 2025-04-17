import 'package:mima_flutter/domain/entities/account.dart';

class AccountModel {
  AccountModel(
    this._accountId,
    this._userId,
    this._username,
    this._displayName,
    this._avatarUrl,
    this._biography,
  );

  AccountModel.fromJson(Map<String, dynamic> json) {
    _accountId = json['_id'] ?? '';
    _userId = json['userId'] ?? '';
    _username = json['username'] ?? '';
    _displayName = json['displayName'] ?? '';
    _avatarUrl = json['avatarUrl'] ?? '';
    _biography = json['biography'] ?? '';
  }

  AccountModel.fromEntity(Account entity) {
    _accountId = entity.accountId;
    _userId = entity.userId;
    _username = entity.username;
    _displayName = entity.displayName;
    _avatarUrl = entity.avatarUrl;
    _biography = entity.biography;
  }

  String? _accountId;
  String? _userId;
  String? _username;
  String? _displayName;
  String? _avatarUrl;
  String? _biography;

  String get accountId => _accountId ?? '';

  String get userId => _userId ?? '';

  String get username => _username ?? '';

  String get displayName => _displayName ?? '';

  String get avatarUrl => _avatarUrl ?? '';

  String get biography => _biography ?? '';

  Map<String, dynamic> toJson() => {
        'userId': _userId,
        'username': _username,
        'displayName': _displayName,
        'avatarUrl': _avatarUrl,
        'biography': _biography,
      };

  Account toEntity() => Account(
        accountId: accountId,
        userId: userId,
        username: username,
        displayName: displayName,
        avatarUrl: avatarUrl,
        biography: biography,
      );
}
