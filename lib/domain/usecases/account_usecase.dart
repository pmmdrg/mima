import 'package:mima_flutter/data/repositories/account_repo.dart';
import 'package:mima_flutter/domain/entities/account.dart';

class GetAccountUseCase {
  const GetAccountUseCase(this.accountRepo);

  final AccountRepo accountRepo;

  Future<List<Account>> execute() async {
    return await accountRepo.getAll() ?? [];
  }
}

class GetAccountByIdUseCase {
  const GetAccountByIdUseCase(this.accountRepo);

  final AccountRepo accountRepo;

  Future<Account?> execute(String accountId) async {
    return await accountRepo.getById(accountId);
  }
}

class CreateAccountUseCase {
  const CreateAccountUseCase(this.accountRepo);

  final AccountRepo accountRepo;

  Future<Account?> execute(Account entity) async {
    return await accountRepo.create(entity);
  }
}

class UpdateAccountUseCase {
  const UpdateAccountUseCase(this.accountRepo);

  final AccountRepo accountRepo;

  Future<Account?> execute(Account entity, String accountId) async {
    return await accountRepo.update(entity, accountId);
  }
}

class DeleteAccountUseCase {
  const DeleteAccountUseCase(this.accountRepo);

  final AccountRepo accountRepo;

  Future<Account?> execute(String accountId) async {
    return await accountRepo.delete(accountId);
  }
}
