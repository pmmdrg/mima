import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/presentation/screens/chat/detail_chat_screen/detail_chat_screen.dart';

mixin ChatMixin {
  void handleTapRoom(BuildContext context, String roomId) {
    context.push(
      DetailChatScreen.pathName,
      extra: {
        'roomId': roomId,
      },
    );
  }
}
