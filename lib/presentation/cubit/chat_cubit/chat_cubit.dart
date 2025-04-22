import 'package:mima_flutter/core/configs/socket_events.dart';
import 'package:mima_flutter/core/mixins/cubit_mixin.dart';
import 'package:mima_flutter/core/networks/services/chat_api_service.dart';
import 'package:mima_flutter/core/networks/services/socket_service.dart';
import 'package:mima_flutter/data/models/message_model.dart';
import 'package:mima_flutter/data/repositories/chat_repo.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/domain/entities/message.dart';
import 'package:mima_flutter/domain/entities/room.dart';
import 'package:mima_flutter/domain/usecases/chat_usecase.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';

class ChatCubit extends BaseCubit<BaseState<List<Message>>>
    with ListCubitMixin<List<Message>> {
  ChatCubit() : super(BaseState(value: [], status: StateStatus.initial));

  static final ChatRepo _chatRepo = ChatRepo(ChatApiService());

  final GetChatHistoryUseCase _getChatHistoryUseCase =
      GetChatHistoryUseCase(_chatRepo);

  final SocketService _socketService = SocketService();

  void sendMessage({
    required Room room,
    required Account sender,
    String text = '',
    List<String> files = const [],
    List<String> mentionIds = const [],
    List<String> accountSeenIds = const [],
  }) {
    final List<Message> messages = [];

    safeEmit(state.copyWith(status: StateStatus.loading));

    _socketService.sendMessage(
      roomId: room.roomId,
      mentionIds: mentionIds,
      text: text,
      files: files,
      accountSeenIds: accountSeenIds,
    );

    final Message message = Message(
      room: room,
      sender: sender,
      text: text,
      files: files,
      accountSeens: const [],
      createdAt: DateTime.now(),
    );

    messages.add(message);

    safeEmit(state.copyWith(
      newValue: [...state.value, ...messages],
      status: StateStatus.success,
    ));
  }

  void receiveMimaMessageHandler(dynamic data) {
    final List<Message> messages = [];

    safeEmit(state.copyWith(status: StateStatus.loading));

    final Message message = MessageModel.fromJson(data).toEntity();

    messages.add(message);
    safeEmit(state.copyWith(
      newValue: [...state.value, ...messages],
      status: StateStatus.success,
    ));
  }

  void getChatHistory({int page = 1, required String roomId}) {
    cubitHandler(_getChatHistoryUseCase.execute(page, roomId));
  }
}

class SocketEventCubit extends BaseCubit<BaseState<Map<String, String>>> {
  SocketEventCubit() : super(BaseState(value: {}));

  void partnerTextingMessageHandler(dynamic data) {
    safeEmit(state.copyWith(status: StateStatus.loading));

    final Map<String, String> fromPartner = {
      'fromPartner': data['from'] ?? '',
      'event': SocketEvents.partnerTextingMessage,
    };

    safeEmit(state.copyWith(
      newValue: {...state.value, ...fromPartner},
      status: StateStatus.success,
    ));
  }

  void partnerSeenMessageHandler(dynamic data) {
    safeEmit(state.copyWith(status: StateStatus.loading));

    final Map<String, String> seenInfo = {
      'fromPartner': data['accountSeenId'] ?? '',
      'messageId': data['messageId'] ?? '',
      'event': SocketEvents.partnerSeenMessage,
    };

    safeEmit(state.copyWith(
      newValue: {...state.value, ...seenInfo},
      status: StateStatus.success,
    ));
  }
}
