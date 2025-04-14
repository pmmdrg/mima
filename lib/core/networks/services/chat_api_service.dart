import 'package:mima_flutter/core/configs/env_configs.dart';
import 'package:mima_flutter/core/constants/api.dart';
import 'package:mima_flutter/core/networks/services/base_api_service.dart';
import 'package:mima_flutter/data/models/account_model.dart';
import 'package:socket_io_client/socket_io_client.dart';

class ChatApiService extends BaseApiService {
  late Socket socket;

  void connectSocket(String accessToken) {
    socket = io(
      EnvConfigs.apiUrl,
      OptionBuilder()
          .setTransports(['websocket'])
          .disableAutoConnect()
          .setExtraHeaders({'Authorization': 'Bearer $accessToken'})
          .build(),
    );

    socket.connect();
    socket.onConnect((_) => print('Connected'));
    socket.onDisconnect((_) => print('Disconnected'));
  }

  void disconnectSocket() {
    socket.dispose();
  }

  Future<List<AccountModel>?> getAllChattedAccounts(int page) async {
    return await get(
      endpoint: '${ApiEndpoint.chat}/users?page=$page',
      fromJson: (json) => (json['data'] as List)
          .map((element) => AccountModel.fromJson(element))
          .toList(),
    );
  }
}
