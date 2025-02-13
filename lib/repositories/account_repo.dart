import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:mima_flutter/models/account_model.dart';

class AccountRepo {
  Future<AccountModel> getAccountByUserId(int userId) async {
    try {
      String jsonString =
          await rootBundle.loadString('assets/data/account_mock.json');

      List<dynamic> data = json.decode(jsonString);

      return data
          .map((account) => AccountModel.fromJson(account))
          .firstWhere((account) => account.accountId == userId);
    } catch (error) {
      throw Exception('Failed to load account');
    }
  }
}
