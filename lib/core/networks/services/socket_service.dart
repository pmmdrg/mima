import 'package:flutter/foundation.dart';
import 'package:mima_flutter/core/configs/env_configs.dart';
import 'package:mima_flutter/core/configs/socket_events.dart';
import 'package:mima_flutter/presentation/cubit/message_cubit/message_cubit.dart';
import 'package:mima_flutter/presentation/cubit/room_cubit/room_cubit.dart';
import 'package:socket_io_client/socket_io_client.dart';

class SocketService {
  static final SocketService _instance = SocketService._internal();

  SocketService._internal();

  factory SocketService() => _instance;

  late Socket _socket;
  late String? _currentAccountId;
  late ChatCubit _chatCubit;
  late ListRoomCubit _listRoomCubit;
  late SocketEventCubit _socketEventCubit;
  late MessageCubit _messageCubit;

  Socket get socket => _socket;

  String get currentAccountId => _currentAccountId ?? '';

  ChatCubit get chatCubit => _chatCubit;

  ListRoomCubit get listRoomCubit => _listRoomCubit;

  SocketEventCubit get socketEventCubit => _socketEventCubit;

  MessageCubit get messageCubit => _messageCubit;

  void setupCubit(
    ChatCubit chatCubit,
    ListRoomCubit listRoomCubit,
    SocketEventCubit socketEventCubit,
    MessageCubit messageCubit,
  ) {
    _chatCubit = chatCubit;
    _listRoomCubit = listRoomCubit;
    _socketEventCubit = socketEventCubit;
    _messageCubit = messageCubit;
  }

  void connectSocket(String accessToken, [String? accountId]) {
    _socket = io(
      EnvConfigs.apiUrl,
      OptionBuilder()
          .setTransports(['websocket'])
          .enableForceNew()
          .disableAutoConnect()
          .setQuery({'token': 'Bearer $accessToken'})
          .build(),
    );
    _currentAccountId = accountId ?? _currentAccountId;

    _socket.connect();
    _socket.onConnect((_) async {
      if (kDebugMode) {
        print('Socket Connected');
      }

      await _listRoomCubit.getRoomByAccountId(accountId: currentAccountId);

      for (final room in _listRoomCubit.state.value) {
        if (room.roomId != null) {
          joinRoom(room.roomId!);
        }
      }

      onReceiveMessage();
      onPartnerTextingMessage();
      onPartnerSeenMessage();
    });
    _socket.onDisconnect((_) {
      if (kDebugMode) {
        print('Socket Disconnected');
      }

      offReceiveMessage();
      offPartnerTextingMessage();
      offPartnerSeenMessage();
    });
  }

  void reconnectSocket(String accessToken, [String? currentAccountId]) {
    if (_socket.connected) {
      disconnectSocket();
    }

    _socket.dispose();

    connectSocket(accessToken, currentAccountId);
  }

  void disconnectSocket() {
    _socket.disconnect();
    _socket.destroy();
    _socket.close();
  }

  void sendMessage({
    required String roomId,
    List<String> mentionIds = const [],
    String text = '',
    List<String> files = const [],
    List<String> accountSeenIds = const [],
  }) {
    final Map<String, dynamic> data = {
      'roomId': roomId,
      'mentionIds': mentionIds,
      'text': text,
      'files': files,
      'accountSeenIds': accountSeenIds,
    };

    _socket.emit(SocketEvents.sendMimaMessage, data);
    _listRoomCubit.getRoomByAccountId(accountId: currentAccountId);
  }

  void joinRoom(String roomId) {
    _socket.emit(SocketEvents.joinMimaRoom, {
      'roomId': roomId,
      'joinedAccount': _currentAccountId,
    });
  }

  void leaveRoom(String roomId) {
    _socket.emit(SocketEvents.leaveMimaRoom, {
      'roomId': roomId,
      'leftAccount': _currentAccountId,
    });
  }

  void textingMessage(String roomId) {
    _socket.emit(SocketEvents.textingMessage, {
      'roomId': roomId,
      'textingAccount': _currentAccountId,
    });
  }

  void seenMessage(String roomId) {
    _socket.emit(SocketEvents.seenMimaMessage, {
      'roomId': roomId,
      'seenAccount': _currentAccountId,
    });
  }

  dynamic receiveMessageHandler(dynamic data) {
    _messageCubit.receiveMimaMessageHandler(data);
    _listRoomCubit.getRoomByAccountId(accountId: currentAccountId);
  }

  dynamic partnerTextingMessageHandler(dynamic data) {
    _socketEventCubit.partnerTextingMessageHandler(data);
  }

  dynamic partnerSeenMessageHandler(dynamic data) {
    _socketEventCubit.partnerSeenMessageHandler(data);
  }

  void onReceiveMessage() {
    _socket.on(SocketEvents.receiveMimaMessage, receiveMessageHandler);
  }

  void onPartnerTextingMessage() {
    _socket.on(
        SocketEvents.partnerTextingMessage, partnerTextingMessageHandler);
  }

  void onPartnerSeenMessage() {
    _socket.on(SocketEvents.partnerSeenMessage, partnerSeenMessageHandler);
  }

  void offPartnerSeenMessage() {
    _socket.off(SocketEvents.partnerSeenMessage, partnerSeenMessageHandler);
  }

  void offPartnerTextingMessage() {
    _socket.off(
        SocketEvents.partnerTextingMessage, partnerTextingMessageHandler);
  }

  void offReceiveMessage() {
    _socket.off(SocketEvents.receiveMimaMessage, receiveMessageHandler);
  }
}
