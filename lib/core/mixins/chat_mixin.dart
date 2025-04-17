import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/networks/services/socket_service.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/domain/entities/room.dart';
import 'package:mima_flutter/presentation/cubit/room_cubit/room_cubit.dart';
import 'package:mima_flutter/presentation/screens/chat/detail_chat_screen/detail_chat_screen.dart';

mixin ChatMixin {
  void handleTapRoom(BuildContext context, String roomId, String withUserId) {
    if
    context.read<RoomCubit>().createRoom(Room(
          roomId: '',
          roomName: roomName,
          members: members,
          type: type,
          avatarUrl: '',
          createdBy: createdBy,
          createdAt: DateTime.now(),
        ));

    context.push(
      DetailChatScreen.pathName,
      extra: {
        'userId': userId,
        'roomId': roomId,
      },
    );
  }
}
