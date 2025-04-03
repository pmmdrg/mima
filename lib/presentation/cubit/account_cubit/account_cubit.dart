import 'package:mima_flutter/core/networks/services/account_api_service.dart';
import 'package:mima_flutter/data/repositories/account_repo.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/domain/usecases/account_usecase.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';

class AccountCubit extends BaseCubit<BaseState<Account?>> {
  AccountCubit() : super(BaseState(initialState: null));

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
    safeEmit(state.copyWith(isLoading: true));
    try {
      safeEmit(state.copyWith(
        state: await getAccountByIdUseCase.execute(accountId),
        isLoading: false,
        isSuccess: true,
      ));
    } catch (error) {
      safeEmit(state.copyWith(
          isLoading: false, isError: true, message: error.toString()));
    }
  }
}

class ListAccountCubit extends BaseCubit<BaseState<List<Account>>> {
  ListAccountCubit() : super(BaseState(initialState: []));

  AccountRepo accountRepo = AccountRepo(AccountApiService());

  Future<void> getAllAccount() async {
    safeEmit(state.copyWith(isLoading: true));
    try {
      safeEmit(state.copyWith(
          state: await accountRepo.getAll(),
          isLoading: false,
          isSuccess: true));
    } catch (error) {
      safeEmit(state.copyWith(
          isLoading: false, isError: true, message: error.toString()));
    }
  }
}
