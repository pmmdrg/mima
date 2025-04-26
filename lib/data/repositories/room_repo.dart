import 'package:mima_flutter/core/networks/services/room_api_service.dart';
import 'package:mima_flutter/data/models/room_model.dart';
import 'package:mima_flutter/data/repositories/base_repo.dart';
import 'package:mima_flutter/domain/entities/room/room.dart';

class RoomRepo extends BaseRepo<Room> {
  RoomRepo(this._roomApiService);

  final RoomApiService _roomApiService;

  Future<List<Room>> getByAccountId(String id, int page) async {
    final List<RoomModel>? data =
        await _roomApiService.getRoomByAccountId(id, page);

    return data?.map((room) => room.toEntity()).toList() ?? [];
  }

  Future<Room?> getOrCreateRoom(
      String selfAccountId, String opponentAccountId) async {
    final RoomModel? data = await _roomApiService.getRoomOrCreateRoom(
        selfAccountId, opponentAccountId);

    return data?.toEntity();
  }

  @override
  Future<Room?> create(Room entity) async {
    final RoomModel? data =
        await _roomApiService.createRoom(RoomModel.fromEntity(entity));

    return data?.toEntity();
  }

  @override
  Future<Room?> delete(String roomId) async {
    final RoomModel? data = await _roomApiService.deleteRoom(roomId);

    return data?.toEntity();
  }

  @override
  Future<List<Room>> getAll(int page) async {
    final List<RoomModel>? data = await _roomApiService.getAllRoom(page);

    return data?.map((room) => room.toEntity()).toList() ?? [];
  }

  @override
  Future<Room?> getById(String roomId) async {
    final RoomModel? data = await _roomApiService.getRoomById(roomId);

    return data?.toEntity();
  }

  @override
  Future<Room?> update(Room entity, String roomId) async {
    final RoomModel? data =
        await _roomApiService.editRoom(roomId, RoomModel.fromEntity(entity));

    return data?.toEntity();
  }
}
