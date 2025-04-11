import 'package:mima_flutter/data/repositories/chat_repo.dart';
import 'package:mima_flutter/domain/entities/account.dart';

class GetChattedAccountUseCase {
  GetChattedAccountUseCase(this._chatRepo);

  final ChatRepo _chatRepo;

  Future<List<Account>> execute(int page) async {
    return await _chatRepo.getChattedAccount(page);
  }
}
