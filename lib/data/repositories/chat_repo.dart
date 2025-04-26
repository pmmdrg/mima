import 'package:mima_flutter/core/networks/services/chat_api_service.dart';
import 'package:mima_flutter/data/models/message_model.dart';
import 'package:mima_flutter/domain/entities/message/message.dart';

class ChatRepo {
  ChatRepo(this._chatApiService);

  final ChatApiService _chatApiService;

  Future<List<Message>> getChatHistory(int page, String roomId) async {
    final List<MessageModel>? data =
        await _chatApiService.getChatHistory(page, roomId);

    return data?.map((message) => message.toEntity()).toList() ?? [];
  }
}
