import 'package:mima_flutter/core/constants/api.dart';
import 'package:mima_flutter/core/networks/services/base_api_service.dart';
import 'package:mima_flutter/data/models/account_model.dart';
import 'package:mima_flutter/data/models/message_model.dart';

class ChatApiService extends BaseApiService {
  Future<List<AccountModel>?> getAllChattedAccounts(int page) async {
    return await get(
      endpoint: '${ApiEndpoint.chat}/users?page=$page',
      fromJson: (json) => (json['data'] as List)
          .map((element) => AccountModel.fromJson(element))
          .toList(),
    );
  }

  Future<List<MessageModel>?> getChatHistory(
      int page, String withUserId) async {
    return await get(
      endpoint: '${ApiEndpoint.chat}/history?page=$page&with=$withUserId',
      fromJson: (json) => (json['data'] as List)
          .map((element) => MessageModel.fromJson(element))
          .toList(),
    );
  }
}
