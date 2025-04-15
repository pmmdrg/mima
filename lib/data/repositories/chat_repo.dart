import 'package:mima_flutter/core/networks/services/chat_api_service.dart';
import 'package:mima_flutter/data/models/account_model.dart';
import 'package:mima_flutter/data/models/message_model.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/domain/entities/message.dart';

class ChatRepo {
  ChatRepo(this._chatApiService);

  final ChatApiService _chatApiService;

  Future<List<ChattedAccount>> getChattedAccount(int page) async {
    final List<ChattedAccountModel>? data =
        await _chatApiService.getAllChattedAccounts(page);

    return data?.map((account) => account.toEntity()).toList() ?? [];
  }

  Future<List<Message>> getChatHistory(int page, String roomId) async {
    final List<MessageModel>? data =
        await _chatApiService.getChatHistory(page, roomId);

    return data?.map((message) => message.toEntity()).toList() ?? [];
  }
}
