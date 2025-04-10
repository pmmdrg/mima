import 'package:mima_flutter/data/repositories/account_repo.dart';
import 'package:mima_flutter/domain/entities/account.dart';

class GetAccountUseCase {
  const GetAccountUseCase(this._accountRepo);

  final AccountRepo _accountRepo;

  Future<List<Account>> execute(int page) async {
    return await _accountRepo.getAll(page);
  }
}

class GetAccountByIdUseCase {
  const GetAccountByIdUseCase(this._accountRepo);

  final AccountRepo _accountRepo;

  Future<Account?> execute(String accountId) async {
    return await _accountRepo.getById(accountId);
  }
}

class GetAccountByUserIdUseCase {
  const GetAccountByUserIdUseCase(this._accountRepo);

  final AccountRepo _accountRepo;

  Future<Account?> execute(String userId) async {
    return await _accountRepo.getByUserId(userId);
  }
}

class CreateAccountUseCase {
  const CreateAccountUseCase(this._accountRepo);

  final AccountRepo _accountRepo;

  Future<Account?> execute(Account entity) async {
    return await _accountRepo.create(entity);
  }
}

class UpdateAccountUseCase {
  const UpdateAccountUseCase(this._accountRepo);

  final AccountRepo _accountRepo;

  Future<Account?> execute(Account entity, String accountId) async {
    return await _accountRepo.update(entity, accountId);
  }
}

class DeleteAccountUseCase {
  const DeleteAccountUseCase(this._accountRepo);

  final AccountRepo _accountRepo;

  Future<Account?> execute(String accountId) async {
    return await _accountRepo.delete(accountId);
  }
}
