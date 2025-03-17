import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mima_flutter/data/models/account_model.dart';
import 'package:mima_flutter/data/repositories/account_repo.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';

class SingleAccountCubit extends BaseCubit<AccountModel> {
  SingleAccountCubit() : super(AccountModel());

  AccountRepo accountRepo = AccountRepo();

  Future<void> getAccountByUserId(String userId) async {
    emit(await accountRepo.getById(userId));
  }
}

class MultiAccountCubit extends Cubit<List<AccountModel>> {
  MultiAccountCubit() : super([]);

  AccountRepo accountRepo = AccountRepo();

  Future<void> getAllAccount() async {}
}
