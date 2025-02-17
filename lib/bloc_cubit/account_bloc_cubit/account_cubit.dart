import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mima_flutter/models/account_model.dart';
import 'package:mima_flutter/repositories/account_repo.dart';

class SingleAccountCubit extends Cubit<AccountModel> {
  SingleAccountCubit() : super(AccountModel());

  AccountRepo accountRepo = AccountRepo();

  Future<void> getAccountByUserId(int userId) async {
    emit(await accountRepo.getAccountByUserId(userId));
  }
}

class MultiAccountCubit extends Cubit<List<AccountModel>> {
  MultiAccountCubit() : super([]);

  AccountRepo accountRepo = AccountRepo();

  Future<void> getAllAccount() async {}
}
