import 'package:mima_flutter/presentation/cubit/file_cubit/file_cubit.dart';
import 'package:mima_flutter/presentation/cubit/message_cubit/message_cubit.dart';
import 'package:mima_flutter/presentation/cubit/room_cubit/room_cubit.dart';

class AppCubits {
  static late final ChatCubit chatCubit;
  static late final ListRoomCubit listRoomCubit;
  static late final SocketEventCubit socketEventCubit;
  static late final MessageCubit messageCubit;
  static late final ConvertToFileCubit convertToFileCubit;

  static void init() {
    chatCubit = ChatCubit();
    listRoomCubit = ListRoomCubit();
    socketEventCubit = SocketEventCubit();
    messageCubit = MessageCubit();
    convertToFileCubit = ConvertToFileCubit();
  }

  static void dispose() {
    chatCubit.close();
    listRoomCubit.close();
    socketEventCubit.close();
    messageCubit.close();
    convertToFileCubit.close();
  }
}
