import 'package:mima_flutter/core/networks/services/account_api_service.dart';
import 'package:mima_flutter/data/repositories/account_repo.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/domain/usecases/account_usecase.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';

class AccountCubit extends BaseCubit<Account?> {
  AccountCubit() : super(null);

  static final AccountRepo _accountRepo = AccountRepo(AccountApiService());

  final GetAccountByIdUseCase getAccountByIdUseCase =
      GetAccountByIdUseCase(_accountRepo);
  final CreateAccountUseCase createAccountUseCase =
      CreateAccountUseCase(_accountRepo);
  final UpdateAccountUseCase updateAccountUseCase =
      UpdateAccountUseCase(_accountRepo);
  final DeleteAccountUseCase deleteAccountUseCase =
      DeleteAccountUseCase(_accountRepo);

  AccountRepo accountRepo = AccountRepo(AccountApiService());

  Future<void> getAccountByAccountId(String accountId) async {
    safeEmit(await getAccountByIdUseCase.execute(accountId));
  }
}

class ListAccountCubit extends BaseCubit<List<Account>?> {
  ListAccountCubit() : super([]);

  AccountRepo accountRepo = AccountRepo(AccountApiService());

  Future<void> getAllAccount() async {
    safeEmit(await accountRepo.getAll());
  }
}
