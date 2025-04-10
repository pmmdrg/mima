import 'package:mima_flutter/domain/entities/user.dart';

class UserModel {
  UserModel(
    this._userId,
    this._email,
  );

  UserModel.fromJson(Map<String, dynamic> json) {
    _userId = json['_id'] ?? '';
    _email = json['email'] ?? '';
  }

  UserModel.fromEntity(User entity) {
    _userId = entity.userId;
    _email = entity.email;
  }

  String? _userId;
  String? _email;

  String get userId => _userId ?? '';

  String get email => _email ?? '';

  Map<String, dynamic> toJson() => {
        'email': _email,
      };

  User toEntity() => User(
        userId: userId,
        email: email,
      );
}
