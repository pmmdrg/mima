import 'package:mima_flutter/core/configs/env_configs.dart';
import 'package:mima_flutter/core/configs/socket_events.dart';
import 'package:socket_io_client/socket_io_client.dart';

class SocketService {
  static final SocketService _instance = SocketService._internal();

  SocketService._internal();

  factory SocketService() => _instance;

  late Socket _socket;
  late String? _currentUserId;

  Socket get socket => _socket;

  String get currentUserId => _currentUserId ?? '';

  void connectSocket(String accessToken, [String? currentUserId]) {
    _socket = io(
      EnvConfigs.apiUrl,
      OptionBuilder()
          .setTransports(['websocket'])
          .disableAutoConnect()
          .setQuery({'token': 'Bearer $accessToken'})
          .build(),
    );
    _currentUserId = currentUserId ?? this.currentUserId;

    _socket.connect();
    _socket.onConnect((_) => print('Socket Connected'));
    _socket.onDisconnect((_) => print('Socket Disconnected'));
  }

  void reconnectSocket(String accessToken, [String? currentUserId]) {
    if (_socket.connected) {
      disconnectSocket();
    }

    _socket.dispose();
    connectSocket(accessToken, currentUserId);
  }

  void disconnectSocket() {
    _socket.disconnect();
  }

  void sendMessage(
      {required String to, String text = '', List<String> files = const []}) {
    final Map<String, dynamic> data = {
      'from': _currentUserId,
      'to': to,
      'text': text,
      'files': files,
    };

    _socket.emit(SocketEvents.sendMimaMessage, data);
  }

  void onReceiveMessage(Function(dynamic) handler) {
    _socket.on(SocketEvents.receiveMimaMessage, handler);
  }
}
