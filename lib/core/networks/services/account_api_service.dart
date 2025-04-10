import 'package:mima_flutter/core/constants/api.dart';
import 'package:mima_flutter/core/networks/services/base_api_service.dart';
import 'package:mima_flutter/data/models/account_model.dart';

class AccountApiService extends BaseApiService {
  Future<List<AccountModel>?> getAllAccount(int page) async {
    return await get(
      endpoint: '${ApiEndpoint.account}?page=$page',
      fromJson: (json) => (json['data'] as List)
          .map((element) => AccountModel.fromJson(element))
          .toList(),
    );
  }

  Future<AccountModel?> getAccountByUserId(String userId) async {
    return await get(
      endpoint: '${ApiEndpoint.account}/user/$userId',
      fromJson: (json) => AccountModel.fromJson(json),
    );
  }

  Future<AccountModel?> getAccountById(String accountId) async {
    return await get(
      endpoint: '${ApiEndpoint.account}/$accountId',
      fromJson: (json) => AccountModel.fromJson(json),
    );
  }

  Future<AccountModel?> createAccount(AccountModel data) async {
    return await post(
      endpoint: ApiEndpoint.account,
      body: data.toJson(),
      fromJson: (json) => AccountModel.fromJson(json),
    );
  }

  Future<AccountModel?> editAccount(String accountId, AccountModel data) async {
    return await update(
      endpoint: '${ApiEndpoint.account}/$accountId',
      body: data.toJson(),
      fromJson: (json) => AccountModel.fromJson(json),
    );
  }

  Future<AccountModel?> deleteAccount(String accountId) async {
    return await delete(
      endpoint: '${ApiEndpoint.account}/$accountId',
      fromJson: (json) => AccountModel.fromJson(json),
    );
  }
}
