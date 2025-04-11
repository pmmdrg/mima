import 'package:mima_flutter/core/configs/socket_events.dart';
import 'package:mima_flutter/core/mixins/cubit_mixin.dart';
import 'package:mima_flutter/core/networks/services/chat_api_service.dart';
import 'package:mima_flutter/data/models/message_model.dart';
import 'package:mima_flutter/data/repositories/chat_repo.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/domain/entities/message.dart';
import 'package:mima_flutter/domain/usecases/chat_usecase.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';
import 'package:socket_io_client/socket_io_client.dart';

class ChatCubit extends BaseCubit<BaseState<List<Message>>> {
  ChatCubit(this.socket, this.currentUserId)
      : super(BaseState(value: [], status: StateStatus.initial)) {
    socket.on(SocketEvents.receiveMimaMessage, _onReceiveMimaMessage);
  }

  final Socket socket;
  final String currentUserId;
  final List<Message> _messages = [];

  void sendMessage(
      {required String to, String text = '', List<String> files = const []}) {
    safeEmit(state.copyWith(status: StateStatus.loading));

    final Map<String, dynamic> data = {
      'from': currentUserId,
      'to': to,
      'text': text,
      'files': files,
    };

    socket.emit(SocketEvents.sendMimaMessage, data);

    final Message message = Message(
      from: currentUserId,
      to: to,
      text: text,
      files: files,
      createdAt: DateTime.now(),
    );

    _messages.add(message);
    safeEmit(state.copyWith(newValue: _messages, status: StateStatus.success));
  }

  void _onReceiveMimaMessage(dynamic data) {
    safeEmit(state.copyWith(status: StateStatus.loading));

    final Message message = MessageModel.fromJson(data).toEntity();

    _messages.add(message);
    safeEmit(state.copyWith(newValue: _messages, status: StateStatus.success));
  }

  @override
  Future<void> close() {
    socket.off(SocketEvents.receiveMimaMessage);
    return super.close();
  }
}

class ListChattedAccountCubit extends BaseCubit<BaseState<List<Account>>>
    with CubitMixin<List<Account>> {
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
