import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/networks/services/socket_service.dart';
import 'package:mima_flutter/presentation/screens/chat/detail_chat_screen/detail_chat_screen.dart';

mixin ChatMixin {
  void handleTapUser(BuildContext context, String roomId, String userId) {
    SocketService().joinRoom(roomId);

    context.push(
      DetailChatScreen.pathName,
      extra: {
        'userId': userId,
        'roomId': roomId,
      },
    );
  }

  String createRoomId(String otherUserId) {
    List<String> combineUserId = [SocketService().currentUserId, otherUserId];

    combineUserId.sort();

    final String roomId = combineUserId.join('_');

    return roomId;
  }
}
