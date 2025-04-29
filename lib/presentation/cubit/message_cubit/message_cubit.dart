import 'dart:async';
import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mima_flutter/core/configs/socket_events.dart';
import 'package:mima_flutter/core/configs/storage_keys.dart';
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
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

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
      final String? accessToken =
          await _secureStorage.read(key: StorageKeys.accessToken);

      fileUrls = await _fileService.uploadFiles(files, accessToken ?? '');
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

class ChatCubit extends Cubit<Stream<List<Message>>> {
  ChatCubit() : super(const Stream.empty()) {
    emit(_messageController.stream);
  }

  static final ChatRepo _chatRepo = ChatRepo(ChatApiService());
  static final StreamController<List<Message>> _messageController =
      StreamController<List<Message>>.broadcast();

  final GetChatHistoryUseCase _getChatHistoryUseCase =
      GetChatHistoryUseCase(_chatRepo);
  final List<Message> _listMessage = [];

  Future<void> getChatHistory({int page = 1, required String roomId}) async {
    final List<Message> chatHistory =
        await _getChatHistoryUseCase.execute(page, roomId);

    _listMessage.clear();
    _listMessage.addAll(chatHistory);
    _messageController.add(List<Message>.from(_listMessage));
  }

  @override
  Future<void> close() {
    _messageController.close();

    return super.close();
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
