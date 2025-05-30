import 'package:mima_flutter/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:mima_flutter/presentation/cubit/file_cubit/file_cubit.dart';
import 'package:mima_flutter/presentation/cubit/message_cubit/message_cubit.dart';
import 'package:mima_flutter/presentation/cubit/post_cubit/post_cubit.dart';
import 'package:mima_flutter/presentation/cubit/room_cubit/room_cubit.dart';
import 'package:rxdart/rxdart.dart';

class AppCubits {
  static final BehaviorSubject<int> currentPostIndex =
      BehaviorSubject<int>.seeded(0);

  static late final AuthCubit authCubit;
  static late final ChatCubit chatCubit;
  static late final ListRoomCubit listRoomCubit;
  static late final SocketEventCubit socketEventCubit;
  static late final MessageCubit messageCubit;
  static late final ConvertToFileCubit convertToFileCubit;
  static late final ListPostCubit listPostCubit;

  static void init() {
    authCubit = AuthCubit();
    chatCubit = ChatCubit();
    listRoomCubit = ListRoomCubit();
    socketEventCubit = SocketEventCubit();
    messageCubit = MessageCubit();
    convertToFileCubit = ConvertToFileCubit();
    listPostCubit = ListPostCubit();
  }

  static void dispose() {
    authCubit.close();
    chatCubit.close();
    listRoomCubit.close();
    socketEventCubit.close();
    messageCubit.close();
    convertToFileCubit.close();
    listPostCubit.close();
  }
}
