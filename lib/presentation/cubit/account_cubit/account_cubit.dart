import 'package:mima_flutter/core/mixins/cubit_mixin.dart';
import 'package:mima_flutter/core/networks/services/account_api_service.dart';
import 'package:mima_flutter/data/repositories/account_repo.dart';
import 'package:mima_flutter/domain/entities/account/account.dart';
import 'package:mima_flutter/domain/usecases/account_usecase.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';

class AccountCubit extends BaseCubit<Account?> with CubitMixin<Account?> {
  AccountCubit() : super(BaseState(value: null, status: StateStatus.initial));

  static final AccountRepo _accountRepo = AccountRepo(AccountApiService());

  final GetAccountByIdUseCase _getAccountByIdUseCase =
      GetAccountByIdUseCase(_accountRepo);
  final CreateAccountUseCase _createAccountUseCase =
      CreateAccountUseCase(_accountRepo);
  final UpdateAccountUseCase _updateAccountUseCase =
      UpdateAccountUseCase(_accountRepo);
  final UpdateAccountDeviceTokenUseCase _updateAccountDeviceTokenUseCase =
      UpdateAccountDeviceTokenUseCase(_accountRepo);
  final DeleteAccountUseCase _deleteAccountUseCase =
      DeleteAccountUseCase(_accountRepo);

  void getAccountByAccountId(String accountId) {
    cubitHandler(_getAccountByIdUseCase.execute(accountId));
  }

  void createAccount(Account entity) {
    cubitHandler(_createAccountUseCase.execute(entity));
  }

  void updateAccount(Account entity, String accountId) {
    cubitHandler(_updateAccountUseCase.execute(entity, accountId));
  }

  void updateAccountDeviceToken(String deviceToken, String accountId) {
    cubitHandler(
        _updateAccountDeviceTokenUseCase.execute(deviceToken, accountId));
  }

  void deleteAccount(String accountId) {
    cubitHandler(_deleteAccountUseCase.execute(accountId));
  }
}

class ListAccountCubit extends BaseCubit<List<Account>>
    with ListCubitMixin<List<Account>> {
  ListAccountCubit() : super(BaseState(value: [], status: StateStatus.initial));

  static final AccountRepo _accountRepo = AccountRepo(AccountApiService());

  final GetAccountUseCase _getAccountUseCase = GetAccountUseCase(_accountRepo);

  void getAllAccount() {
    cubitHandler(_getAccountUseCase.execute(1));
  }

  @override
  void loadMore() {
    cubitHandler(_getAccountUseCase.execute(state.page), addToPrevState: true);
  }
}
