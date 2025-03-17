import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:mima_flutter/data/models/account_model.dart';
import 'package:mima_flutter/data/repositories/base_repo.dart';

class AccountRepo extends BaseRepo<AccountModel> {
  @override
  Future<AccountModel> getById(String id) async {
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
  Future<void> create(AccountModel entity) {
    // TODO: implement create
    throw UnimplementedError();
  }

  @override
  Future<void> delete(String id) {
    // TODO: implement delete
    throw UnimplementedError();
  }

  @override
  Future<List<AccountModel>> getAll() {
    // TODO: implement getAll
    throw UnimplementedError();
  }

  @override
  Future<void> update(AccountModel entity, String id) {
    // TODO: implement update
    throw UnimplementedError();
  }
}
