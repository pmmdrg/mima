import 'package:mima_flutter/data/repositories/room_repo.dart';
import 'package:mima_flutter/domain/entities/room/room.dart';

class GetRoomUseCase {
  const GetRoomUseCase(this._roomRepo);

  final RoomRepo _roomRepo;

  Future<List<Room>> execute(int page) async {
    return await _roomRepo.getAll(page);
  }
}

class GetRoomByIdUseCase {
  const GetRoomByIdUseCase(this._roomRepo);

  final RoomRepo _roomRepo;

  Future<Room?> execute(String roomId) async {
    return await _roomRepo.getById(roomId);
  }
}

class GetRoomByAccountIdUseCase {
  const GetRoomByAccountIdUseCase(this._roomRepo);

  final RoomRepo _roomRepo;

  Future<List<Room>> execute(String accountId, int page) async {
    return await _roomRepo.getByAccountId(accountId, page);
  }
}

class GetOrCreateRoomUseCase {
  const GetOrCreateRoomUseCase(this._roomRepo);

  final RoomRepo _roomRepo;

  Future<Room?> execute(String selfAccountId, String opponentAccountId) async {
    return await _roomRepo.getOrCreateRoom(selfAccountId, opponentAccountId);
  }
}

class CreateRoomUseCase {
  const CreateRoomUseCase(this._roomRepo);

  final RoomRepo _roomRepo;

  Future<Room?> execute(Room entity) async {
    return await _roomRepo.create(entity);
  }
}

class UpdateRoomUseCase {
  const UpdateRoomUseCase(this._roomRepo);

  final RoomRepo _roomRepo;

  Future<Room?> execute(Room entity, String roomId) async {
    return await _roomRepo.update(entity, roomId);
  }
}

class DeleteRoomUseCase {
  const DeleteRoomUseCase(this._roomRepo);

  final RoomRepo _roomRepo;

  Future<Room?> execute(String roomId) async {
    return await _roomRepo.delete(roomId);
  }
}
