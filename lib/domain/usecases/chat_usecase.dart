import 'package:mima_flutter/data/repositories/chat_repo.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/domain/entities/message.dart';

class GetChattedAccountUseCase {
  GetChattedAccountUseCase(this._chatRepo);

  final ChatRepo _chatRepo;

  Future<List<ChattedAccount>> execute(int page) async {
    return await _chatRepo.getChattedAccount(page);
  }
}

class GetChatHistoryUseCase {
  GetChatHistoryUseCase(this._chatRepo);

  final ChatRepo _chatRepo;

  Future<List<Message>> execute(int page, String roomId) async {
    return await _chatRepo.getChatHistory(page, roomId);
  }
}
