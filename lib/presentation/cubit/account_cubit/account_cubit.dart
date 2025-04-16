import 'package:mima_flutter/core/mixins/cubit_mixin.dart';
import 'package:mima_flutter/core/networks/services/account_api_service.dart';
import 'package:mima_flutter/data/repositories/account_repo.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/domain/usecases/account_usecase.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';

class AccountCubit extends BaseCubit<BaseState<Account?>>
    with CubitMixin<Account?> {
  AccountCubit() : super(BaseState(value: null, status: StateStatus.initial));

  static final AccountRepo _accountRepo = AccountRepo(AccountApiService());

  final GetAccountByIdUseCase _getAccountByIdUseCase =
      GetAccountByIdUseCase(_accountRepo);
  final GetAccountByUserIdUseCase _getAccountByUserIdUseCase =
      GetAccountByUserIdUseCase(_accountRepo);
  final CreateAccountUseCase _createAccountUseCase =
      CreateAccountUseCase(_accountRepo);
  final UpdateAccountUseCase _updateAccountUseCase =
      UpdateAccountUseCase(_accountRepo);
  final DeleteAccountUseCase _deleteAccountUseCase =
      DeleteAccountUseCase(_accountRepo);

  void getAccountByAccountId(String accountId) {
    cubitHandler(_getAccountByIdUseCase.execute(accountId));
  }

  void getAccountByUserId(String userId) {
    cubitHandler(_getAccountByUserIdUseCase.execute(userId));
  }
}

class ListAccountCubit extends BaseCubit<BaseState<List<Account>>>
    with ListCubitMixin<List<Account>> {
  ListAccountCubit() : super(BaseState(value: [], status: StateStatus.initial));

  static final AccountRepo _accountRepo = AccountRepo(AccountApiService());

  final GetAccountUseCase _getAccountUseCase = GetAccountUseCase(_accountRepo);

  void getAllAccount({int page = 1}) {
    cubitHandler(_getAccountUseCase.execute(page));
  }
}
