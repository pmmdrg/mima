import 'package:mima_flutter/core/mixins/cubit_mixin.dart';
import 'package:mima_flutter/core/networks/services/room_api_service.dart';
import 'package:mima_flutter/data/repositories/room_repo.dart';
import 'package:mima_flutter/domain/entities/room/room.dart';
import 'package:mima_flutter/domain/usecases/room_usecase.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';

class RoomCubit extends BaseCubit<Room?> with CubitMixin<Room?> {
  RoomCubit() : super(BaseState(value: null, status: StateStatus.initial));

  static final RoomRepo _roomRepo = RoomRepo(RoomApiService());

  final GetRoomByIdUseCase _getRoomByIdUseCase = GetRoomByIdUseCase(_roomRepo);
  final GetOrCreateRoomUseCase _getOrCreateRoomUseCase =
      GetOrCreateRoomUseCase(_roomRepo);
  final CreateRoomUseCase _createRoomUseCase = CreateRoomUseCase(_roomRepo);
  final UpdateRoomUseCase _updateRoomUseCase = UpdateRoomUseCase(_roomRepo);
  final DeleteRoomUseCase _deleteRoomUseCase = DeleteRoomUseCase(_roomRepo);

  void getRoomByRoomId(String roomId) {
    cubitHandler(_getRoomByIdUseCase.execute(roomId));
  }

  void getOrCreateRoom(String selfAccountId, String opponentAccountId) {
    cubitHandler(
        _getOrCreateRoomUseCase.execute(selfAccountId, opponentAccountId));
  }

  void createRoom(Room entity) {
    cubitHandler(_createRoomUseCase.execute(entity));
  }

  void updateRoom(String roomId, Room entity) {
    cubitHandler(_updateRoomUseCase.execute(entity, roomId));
  }

  void deleteRoom(String roomId) {
    cubitHandler(_deleteRoomUseCase.execute(roomId));
  }
}

class ListRoomCubit extends BaseCubit<List<Room>>
    with ListCubitMixin<List<Room>> {
  ListRoomCubit() : super(BaseState(value: [], status: StateStatus.initial));

  static final RoomRepo _roomRepo = RoomRepo(RoomApiService());

  final GetRoomUseCase _getRoomUseCase = GetRoomUseCase(_roomRepo);
  final GetRoomByAccountIdUseCase _getRoomByAccountIdUseCase =
      GetRoomByAccountIdUseCase(_roomRepo);

  void getAllRoom() {
    cubitHandler(_getRoomUseCase.execute(1));
  }

  Future<void> getRoomByAccountId({required String accountId}) async {
    await cubitHandler(_getRoomByAccountIdUseCase.execute(accountId, 1));
  }

  @override
  void loadMore() {
    cubitHandler(_getRoomUseCase.execute(state.page), addToPrevState: true);
  }

  void loadMoreRoomByAccountId({required String accountId}) {
    cubitHandler(
      _getRoomByAccountIdUseCase.execute(accountId, state.page),
      addToPrevState: true,
    );
  }
}
