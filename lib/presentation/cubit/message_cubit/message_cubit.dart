import 'dart:async';
import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mima_flutter/core/configs/socket_events.dart';
import 'package:mima_flutter/core/networks/services/chat_api_service.dart';
import 'package:mima_flutter/core/networks/services/file_service.dart';
import 'package:mima_flutter/core/networks/services/socket_service.dart';
import 'package:mima_flutter/data/models/message_model.dart';
import 'package:mima_flutter/data/repositories/chat_repo.dart';
import 'package:mima_flutter/domain/entities/account/account.dart';
import 'package:mima_flutter/domain/entities/message/message.dart';
import 'package:mima_flutter/domain/usecases/chat_usecase.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';

class MessageCubit extends Cubit<Stream<Message>> {
  MessageCubit() : super(const Stream.empty()) {
    emit(messageController.stream);
  }

  final StreamController<Message> messageController =
      StreamController<Message>.broadcast();

  final SocketService _socketService = SocketService();
  final FileService _fileService = FileService();

  Future<void> sendMessage({
    required String roomId,
    required Account sender,
    String text = '',
    List<File> files = const [],
    List<String> mentionIds = const [],
    List<String> accountSeenIds = const [],
  }) async {
    List<String> fileUrls = [];

    if (files.isNotEmpty) {
      fileUrls = await _fileService.uploadFiles(files);
    }

    _socketService.sendMessage(
      roomId: roomId,
      mentionIds: mentionIds,
      text: text,
      files: fileUrls,
      accountSeenIds: accountSeenIds,
    );
  }

  void receiveMimaMessageHandler(dynamic data) {
    final Message message = MessageModel.fromJson(data).toEntity();

    messageController.add(message);
  }

  @override
  Future<void> close() {
    messageController.close();

    return super.close();
  }
}

class ChatCubit extends BaseCubit<Stream<List<Message>>> {
  ChatCubit()
      : super(BaseState(
          value: const Stream.empty(),
          status: StateStatus.initial,
        ));

  static final ChatRepo _chatRepo = ChatRepo(ChatApiService());
  final StreamController<List<Message>> messageController =
      StreamController<List<Message>>.broadcast();

  final GetChatHistoryUseCase _getChatHistoryUseCase =
      GetChatHistoryUseCase(_chatRepo);
  final List<Message> _listMessage = [];
  int _page = 1;

  Future<void> getChatHistory({required String roomId}) async {
    safeEmit(state.copyWith(
      newValue: messageController.stream,
      status: StateStatus.loading,
    ));

    final List<Message> chatHistory =
        await _getChatHistoryUseCase.execute(1, roomId);

    _listMessage.clear();
    _listMessage.addAll(chatHistory);
    messageController.add(List<Message>.from(_listMessage));

    safeEmit(state.copyWith(status: StateStatus.success));
  }

  Future<void> loadMoreChatHistory({required String roomId}) async {
    safeEmit(state.copyWith(status: StateStatus.loading));
    _page++;

    final List<Message> chatHistory =
        await _getChatHistoryUseCase.execute(_page, roomId);

    if (chatHistory.isNotEmpty) {
      _listMessage.addAll(chatHistory);
      messageController.add(List<Message>.from(_listMessage));

      safeEmit(state.copyWith(status: StateStatus.success));
    } else {
      state.copyWith(status: StateStatus.success, hasMore: false);
    }
  }

  @override
  Future<void> close() {
    messageController.close();

    return super.close();
  }
}

class SocketEventCubit extends BaseCubit<Map<String, String>> {
  SocketEventCubit() : super(BaseState(value: {}));

  Future<void> partnerTextingMessageHandler(dynamic data) async {
    safeEmit(state.copyWith(status: StateStatus.loading));

    final Map<String, String> fromPartner = {
      'fromPartner': data['from'].toString(),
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
      'partnerName': data['accountSeenDisplayName'],
      'event': SocketEvents.partnerSeenMessage,
    };

    safeEmit(state.copyWith(
      newValue: {...state.value, ...seenInfo},
      status: StateStatus.success,
    ));
  }
}
