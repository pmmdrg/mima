import 'package:mima_flutter/data/repositories/room_repo.dart';
import 'package:mima_flutter/domain/entities/room.dart';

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

class GetRoomByUserIdUseCase {
  const GetRoomByUserIdUseCase(this._roomRepo);

  final RoomRepo _roomRepo;

  Future<List<Room>> execute(String userId, int page) async {
    return await _roomRepo.getByUserId(userId, page);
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
