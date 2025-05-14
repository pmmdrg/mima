import 'package:mima_flutter/core/networks/services/account_api_service.dart';
import 'package:mima_flutter/data/models/account_model.dart';
import 'package:mima_flutter/data/repositories/base_repo.dart';
import 'package:mima_flutter/domain/entities/account/account.dart';

class AccountRepo extends BaseRepo<Account> {
  AccountRepo(this._accountApiService);

  final AccountApiService _accountApiService;

  @override
  Future<Account?> getById(String id) async {
    final AccountModel? data = await _accountApiService.getAccountById(id);

    return data?.toEntity();
  }

  @override
  Future<Account?> create(Account entity) async {
    final AccountModel? data =
        await _accountApiService.createAccount(AccountModel.fromEntity(entity));

    return data?.toEntity();
  }

  @override
  Future<Account?> delete(String accountId) async {
    final AccountModel? data =
        await _accountApiService.deleteAccount(accountId);

    return data?.toEntity();
  }

  @override
  Future<List<Account>> getAll(int page) async {
    final List<AccountModel>? data =
        await _accountApiService.getAllAccount(page);

    return data?.map((account) => account.toEntity()).toList() ?? [];
  }

  @override
  Future<Account?> update(Account entity, String accountId) async {
    final AccountModel? data = await _accountApiService.editAccount(
        accountId, AccountModel.fromEntity(entity));

    return data?.toEntity();
  }

  Future<Account?> updateDeviceToken(
      String deviceToken, String accountId) async {
    final AccountModel? data =
        await _accountApiService.editAccountDeviceToken(accountId, deviceToken);

    return data?.toEntity();
  }
}
