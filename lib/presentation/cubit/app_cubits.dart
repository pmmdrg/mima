import 'package:mima_flutter/presentation/cubit/file_cubit/file_cubit.dart';
import 'package:mima_flutter/presentation/cubit/message_cubit/message_cubit.dart';
import 'package:mima_flutter/presentation/cubit/room_cubit/room_cubit.dart';

class AppCubits {
  static late final ChatCubit _chatCubit;
  static late final ListRoomCubit _listRoomCubit;
  static late final SocketEventCubit _socketEventCubit;
  static late final MessageCubit _messageCubit;
  static late final ConvertToFileCubit _convertToFileCubit;

  static void init() {
    _chatCubit = ChatCubit();
    _listRoomCubit = ListRoomCubit();
    _socketEventCubit = SocketEventCubit();
    _messageCubit = MessageCubit();
    _convertToFileCubit = ConvertToFileCubit();
  }

  static void dispose() {
    _chatCubit.close();
    _listRoomCubit.close();
    _socketEventCubit.close();
    _messageCubit.close();
    _convertToFileCubit.close();
  }
}
