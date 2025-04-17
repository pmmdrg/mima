import 'package:mima_flutter/core/configs/env_configs.dart';
import 'package:mima_flutter/core/configs/socket_events.dart';
import 'package:mima_flutter/presentation/cubit/chat_cubit/chat_cubit.dart';
import 'package:mima_flutter/presentation/cubit/room_cubit/room_cubit.dart';
import 'package:socket_io_client/socket_io_client.dart';

class SocketService {
  static final SocketService _instance = SocketService._internal();

  SocketService._internal();

  factory SocketService() => _instance;

  late Socket _socket;
  late String? _currentUserId;
  late ChatCubit _chatCubit;
  late ListRoomCubit _listRoomCubit;
  late SocketEventCubit _socketEventCubit;

  Socket get socket => _socket;

  String get currentUserId => _currentUserId ?? '';

  ChatCubit get chatCubit => _chatCubit;

  ListRoomCubit get listRoomCubit => _listRoomCubit;

  SocketEventCubit get socketEventCubit => _socketEventCubit;

  void setupCubit(
    ChatCubit chatCubit,
    ListRoomCubit listRoomCubit,
    SocketEventCubit socketEventCubit,
  ) {
    _chatCubit = chatCubit;
    _listRoomCubit = listRoomCubit;
    _socketEventCubit = socketEventCubit;
  }

  void connectSocket(String accessToken, [String? userId]) {
    _socket = io(
      EnvConfigs.apiUrl,
      OptionBuilder()
          .setTransports(['websocket'])
          .enableForceNew()
          .disableAutoConnect()
          .setQuery({'token': 'Bearer $accessToken'})
          .build(),
    );
    _currentUserId = userId ?? _currentUserId;

    _socket.connect();
    _socket.onConnect((_) {
      print('Socket Connected');

      _listRoomCubit.getRoomByUserId(userId: currentUserId);

      for (final room in _listRoomCubit.state.value) {
        joinRoom(room.roomId);
      }

      onReceiveMessage();
      onPartnerTextingMessage();
      onPartnerSeenMessage();
    });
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
    _socket.destroy();
    _socket.close();
  }

  void sendMessage({
    required String roomId,
    required String to,
    String text = '',
    List<String> files = const [],
  }) {
    final Map<String, dynamic> data = {
      'roomId': roomId,
      'from': _currentUserId,
      'to': to,
      'text': text,
      'files': files,
    };

    _socket.emit(SocketEvents.sendMimaMessage, data);
    _listRoomCubit.getAllRoom();
  }

  void onReceiveMessage() {
    _socket.on(SocketEvents.receiveMimaMessage, (data) {
      _chatCubit.receiveMimaMessageHandler(data);
      _listRoomCubit.getAllRoom();
    });
  }

  void joinRoom(String roomId) {
    _socket.emit(SocketEvents.joinMimaRoom, {
      'roomId': roomId,
      'joinedUser': _currentUserId,
    });
  }

  void leaveRoom(String roomId) {
    _socket.emit(SocketEvents.leaveMimaRoom, {
      'roomId': roomId,
      'leftUser': _currentUserId,
    });
  }

  void textingMessage(String roomId, String textingUser) {
    _socket.emit(SocketEvents.textingMessage, {
      'roomId': roomId,
      'textingUser': textingUser,
    });
  }

  void onPartnerTextingMessage() {
    _socket.on(SocketEvents.partnerTextingMessage, (data) {
      _socketEventCubit.partnerTextingMessageHandler(data);
    });
  }

  void seenMessage(String roomId, String messageId, String seenUser) {
    _socket.emit(SocketEvents.seenMimaMessage, {
      'roomId': roomId,
      'messageId': messageId,
      'seenUser': seenUser,
    });
  }

  void onPartnerSeenMessage() {
    _socket.on(SocketEvents.partnerSeenMessage, (data) {
      _socketEventCubit.partnerSeenMessageHandler(data);
    });
  }
}
