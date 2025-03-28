import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:mima_flutter/core/networks/services/account_api_service.dart';
import 'package:mima_flutter/data/models/account_model.dart';
import 'package:mima_flutter/data/repositories/base_repo.dart';

class AccountRepo extends BaseRepo<AccountModel> {
  AccountRepo(this._accountApiService);

  final AccountApiService _accountApiService;

  @override
  Future<AccountModel?> getById(String id) async {
    try {
      String jsonString =
          await rootBundle.loadString('assets/data/account_mock.json');

      List<dynamic> data = json.decode(jsonString);

      return data
          .map((account) => AccountModel.fromJson(account))
          .firstWhere((account) => account.accountId == id);
    } catch (error) {
      throw Exception('Failed to load account');
    }
  }

  @override
  Future<AccountModel?> create(AccountModel entity) async {
    return await _accountApiService.createAccount(entity);
  }

  @override
  Future<AccountModel?> delete(String aid) async {
    return await _accountApiService.deleteAccount(aid);
  }

  @override
  Future<List<AccountModel>?> getAll() async {
    return await _accountApiService.getAllAccount();
  }

  @override
  Future<AccountModel?> update(AccountModel entity, String aid) async {
    return await _accountApiService.editAccount(aid, entity);
  }
}
