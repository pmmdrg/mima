import 'package:mima_flutter/core/constants/api.dart';
import 'package:mima_flutter/core/networks/services/base_api_service.dart';
import 'package:mima_flutter/data/models/account_model.dart';

class AccountApiService extends BaseApiService {
  Future<List<AccountModel>?> getAllAccount() async {
    return await get(
      endpoint: ApiEndpoint.account,
      fromJson: (json) {
        return (json as List)
            .map((element) => AccountModel.fromJson(element))
            .toList();
      },
    );
  }

  Future<AccountModel?> getAccountById(String aid) async {
    return await get(
      endpoint: '${ApiEndpoint.account}/$aid',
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

  Future<AccountModel?> editAccount(String aid, AccountModel data) async {
    return await update(
      endpoint: '${ApiEndpoint.account}/$aid',
      body: data.toJson(),
      fromJson: (json) => AccountModel.fromJson(json),
    );
  }

  Future<AccountModel?> deleteAccount(String aid) async {
    return await delete(
      endpoint: '${ApiEndpoint.account}/$aid',
      fromJson: (json) => AccountModel.fromJson(json),
    );
  }
}
