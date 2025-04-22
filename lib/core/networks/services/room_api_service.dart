import 'package:mima_flutter/core/constants/api.dart';
import 'package:mima_flutter/core/networks/services/base_api_service.dart';
import 'package:mima_flutter/data/models/room_model.dart';

class RoomApiService extends BaseApiService {
  Future<List<RoomModel>?> getAllRoom(int page) async {
    return await get(
      endpoint: ApiEndpoint.room,
      queries: {'page': page},
      fromJson: (json) => (json['data'] as List)
          .map<RoomModel>((element) => RoomModel.fromJson(element))
          .toList(),
    );
  }

  Future<RoomModel?> getRoomById(String roomId) async {
    return await get(
      endpoint: ApiEndpoint.room,
      params: roomId,
      fromJson: (json) => RoomModel.fromJson(json),
    );
  }

  Future<List<RoomModel>?> getRoomByAccountId(
      String accountId, int page) async {
    return await get(
      endpoint: '${ApiEndpoint.room}/account',
      params: accountId,
      queries: {'page': page},
      fromJson: (json) => (json['data'] as List)
          .map<RoomModel>((element) => RoomModel.fromJson(element))
          .toList(),
    );
  }

  Future<RoomModel?> getRoomOrCreateRoom(
      String selfAccountId, String opponentAccountId) async {
    return await get(
      endpoint: '${ApiEndpoint.room}/accounts',
      queries: {'self': selfAccountId, 'opponent': opponentAccountId},
      fromJson: (json) => RoomModel.fromJson(json),
    );
  }

  Future<RoomModel?> createRoom(RoomModel data) async {
    return await post(
      endpoint: ApiEndpoint.room,
      body: data.toJson(),
      fromJson: (json) => RoomModel.fromJson(json),
    );
  }

  Future<RoomModel?> editRoom(String roomId, RoomModel data) async {
    return await update(
      endpoint: ApiEndpoint.room,
      params: roomId,
      body: data.toJson(),
      fromJson: (json) => RoomModel.fromJson(json),
    );
  }

  Future<RoomModel?> deleteRoom(String roomId) async {
    return await delete(
      endpoint: ApiEndpoint.room,
      params: roomId,
      fromJson: (json) => RoomModel.fromJson(json),
    );
  }
}
