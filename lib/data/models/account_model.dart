import 'package:mima_flutter/domain/entities/account/account.dart';

class AccountModel {
  AccountModel(
    this._accountId,
    this._username,
    this._displayName,
    this._avatarUrl,
    this._biography,
    this._deviceTokens,
  );

  AccountModel.fromJson(Map<String, dynamic> json) {
    _accountId = json['_id'];
    _username = json['username'];
    _displayName = json['displayName'];
    _avatarUrl = json['avatarUrl'];
    _biography = json['biography'];
    _deviceTokens =
        json['deviceTokens']?.map<String>((token) => token.toString()).toList();
  }

  AccountModel.fromEntity(Account entity) {
    _accountId = entity.accountId;
    _username = entity.username;
    _displayName = entity.displayName;
    _avatarUrl = entity.avatarUrl;
    _biography = entity.biography;
    _deviceTokens = entity.deviceTokens;
  }

  String? _accountId;
  String? _username;
  String? _displayName;
  String? _avatarUrl;
  String? _biography;
  List<String>? _deviceTokens;

  Map<String, dynamic> toJson() => {
        'username': _username,
        'displayName': _displayName,
        'avatarUrl': _avatarUrl,
        'biography': _biography,
        'deviceTokens': _deviceTokens,
      };

  Account toEntity() => Account(
        accountId: _accountId,
        username: _username,
        displayName: _displayName,
        avatarUrl: _avatarUrl,
        biography: _biography,
        deviceTokens: _deviceTokens,
      );
}
