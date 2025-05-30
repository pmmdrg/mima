import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mima_flutter/core/configs/storage_keys.dart';
import 'package:mima_flutter/presentation/cubit/app_cubits.dart';

mixin AppMixin {
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  String get currentAccountId =>
      AppCubits.authCubit.state.value.accountId ?? '';

  Future<String> getAccessToken() async =>
      await _secureStorage.read(key: StorageKeys.accessToken) ?? '';

  Future<String> getRefreshToken() async =>
      await _secureStorage.read(key: StorageKeys.refreshToken) ?? '';

  Future<String> getRememberedEmail() async =>
      await _secureStorage.read(key: StorageKeys.mimaEmail) ?? '';

  Future<bool> getIsRememberEmail() async =>
      await _secureStorage.read(key: StorageKeys.isRememberEmail) == 'true';

  Future<String> getAccountId() async =>
      await _secureStorage.read(key: StorageKeys.accountId) ?? '';

  Future<void> saveAccessToken(String accessToken) async => await _secureStorage
      .write(key: StorageKeys.accessToken, value: accessToken);

  Future<void> saveRefreshToken(String refreshToken) async =>
      await _secureStorage.write(
          key: StorageKeys.refreshToken, value: refreshToken);

  Future<void> saveRememberedEmail(String email) async =>
      await _secureStorage.write(key: StorageKeys.mimaEmail, value: email);

  Future<void> saveIsRememberEmail(bool isRememberEmail) async =>
      await _secureStorage.write(
          key: StorageKeys.isRememberEmail,
          value: isRememberEmail ? 'true' : 'false');

  Future<void> saveAccountId(String accountId) async =>
      await _secureStorage.write(key: StorageKeys.accountId, value: accountId);

  Future<void> clearStorage() async {
    await _secureStorage.deleteAll();
  }
}
