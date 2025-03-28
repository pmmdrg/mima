import 'package:mima_flutter/core/networks/services/account_api_service.dart';
import 'package:mima_flutter/data/models/account_model.dart';
import 'package:mima_flutter/data/repositories/account_repo.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';

class AccountCubit extends BaseCubit<AccountModel?> {
  AccountCubit() : super(null);

  AccountRepo accountRepo = AccountRepo(AccountApiService());

  Future<void> getAccountByAccountId(String accountId) async {
    safeEmit(await accountRepo.getById(accountId));
  }
}

class ListAccountCubit extends BaseCubit<List<AccountModel>?> {
  ListAccountCubit() : super([]);

  AccountRepo accountRepo = AccountRepo(AccountApiService());

  Future<void> getAllAccount() async {
    safeEmit(await accountRepo.getAll());
  }
}
