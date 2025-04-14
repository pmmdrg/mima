import 'package:mima_flutter/core/mixins/cubit_mixin.dart';
import 'package:mima_flutter/core/networks/services/chat_api_service.dart';
import 'package:mima_flutter/core/networks/services/socket_service.dart';
import 'package:mima_flutter/data/models/message_model.dart';
import 'package:mima_flutter/data/repositories/chat_repo.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/domain/entities/message.dart';
import 'package:mima_flutter/domain/usecases/chat_usecase.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';

class ChatCubit extends BaseCubit<BaseState<List<Message>>>
    with ListCubitMixin<List<Message>> {
  ChatCubit() : super(BaseState(value: [], status: StateStatus.initial)) {
    _socketService.onReceiveMessage(_receiveMimaMessageHandler);
  }

  static final ChatRepo _chatRepo = ChatRepo(ChatApiService());

  final GetChatHistoryUseCase _getChatHistoryUseCase =
      GetChatHistoryUseCase(_chatRepo);

  final List<Message> _messages = [];
  final SocketService _socketService = SocketService();

  void sendMessage(
      {required String to, String text = '', List<String> files = const []}) {
    safeEmit(state.copyWith(status: StateStatus.loading));

    _socketService.sendMessage(to: to, text: text, files: files);

    final Message message = Message(
      from: _socketService.currentUserId,
      to: to,
      text: text,
      files: files,
      createdAt: DateTime.now(),
    );

    _messages.add(message);
    safeEmit(state.copyWith(newValue: _messages, status: StateStatus.success));
  }

  void _receiveMimaMessageHandler(dynamic data) {
    safeEmit(state.copyWith(status: StateStatus.loading));

    final Message message = MessageModel.fromJson(data).toEntity();

    _messages.add(message);
    safeEmit(state.copyWith(newValue: _messages, status: StateStatus.success));
  }

  void getChatHistory({int page = 1, required String withUserId}) {
    cubitHandler(_getChatHistoryUseCase.execute(page, withUserId));
  }
}

class ListChattedAccountCubit extends BaseCubit<BaseState<List<Account>>>
    with ListCubitMixin<List<Account>> {
  ListChattedAccountCubit()
      : super(BaseState(
          value: [],
          status: StateStatus.initial,
        ));

  static final ChatRepo _chatRepo = ChatRepo(ChatApiService());

  final GetChattedAccountUseCase _getChattedAccountUseCase =
      GetChattedAccountUseCase(_chatRepo);

  void getChattedAccount({int page = 1}) {
    cubitHandler(_getChattedAccountUseCase.execute(page));
  }
}
