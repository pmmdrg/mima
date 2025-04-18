import 'package:mima_flutter/domain/entities/user.dart';

class UserModel {
  UserModel(
    this._userId,
    this._email,
    this._password,
    this._accountId,
    this._role,
  );

  UserModel.fromJson(Map<String, dynamic> json) {
    _userId = json['_id'] ?? '';
    _email = json['email'] ?? '';
    _password = json['password'] ?? '';
    _accountId = json['accountId'] ?? '';
    _role = json['role'] ?? '';
  }

  UserModel.fromEntity(User entity) {
    _userId = entity.userId;
    _email = entity.email;
    _password = entity.password;
    _accountId = entity.accountId;
    _role = entity.role;
  }

  String? _userId;
  String? _email;
  String? _password;
  String? _accountId;
  String? _role;

  String get userId => _userId ?? '';

  String get email => _email ?? '';

  String get password => _password ?? '';

  String get accountId => _accountId ?? '';

  String get role => _role ?? '';

  Map<String, dynamic> toJson() => {
        'email': _email,
        'password': _password,
        'accountId': _accountId,
        'role': _role,
      };

  User toEntity() => User(
        userId: userId,
        email: email,
        password: password,
        accountId: accountId,
        role: role,
      );
}
