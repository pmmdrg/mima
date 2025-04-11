import 'package:mima_flutter/core/networks/services/chat_api_service.dart';
import 'package:mima_flutter/data/models/account_model.dart';
import 'package:mima_flutter/domain/entities/account.dart';

class ChatRepo {
  ChatRepo(this._chatApiService);

  final ChatApiService _chatApiService;

  Future<List<Account>> getChattedAccount(int page) async {
    final List<AccountModel>? data =
        await _chatApiService.getAllChattedAccounts(page);

    return data?.map((account) => account.toEntity()).toList() ?? [];
  }
}
