import 'package:mima_flutter/domain/entities/user.dart';

class UserModel {
  UserModel(
    this._userId,
    this._email,
    this._dateOfBirth,
  );

  UserModel.fromJson(Map<String, dynamic> json) {
    _userId = json['userId'] ?? '';
    _email = json['email'] ?? '';
    _dateOfBirth = json['date_of_birth'];
  }

  UserModel.fromEntity(User entity) {
    _userId = entity.userId;
    _email = entity.email;
    _dateOfBirth = entity.dateOfBirth;
  }

  String? _userId;
  String? _email;
  String? _dateOfBirth;

  String get userId => _userId ?? '';

  String get email => _email ?? '';

  String get dateOfBirth => _dateOfBirth ?? '';

  Map<String, dynamic> toJson() => {
        'userId': _userId,
        'email': _email,
        'dateOfBirth': _dateOfBirth,
      };

  User toEntity() => User(
        userId: userId,
        email: email,
        dateOfBirth: dateOfBirth,
      );
}
