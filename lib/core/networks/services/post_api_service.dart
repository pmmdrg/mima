import 'package:mima_flutter/core/constants/api.dart';
import 'package:mima_flutter/core/networks/services/base_api_service.dart';
import 'package:mima_flutter/data/models/post_model.dart';

class PostApiService extends BaseApiService {
  Future<List<PostModel>?> getAllPost() async {
    return await get(
      endpoint: ApiEndpoint.post,
      fromJson: (json) {
        return (json as List)
            .map((element) => PostModel.fromJson(element))
            .toList();
      },
    );
  }

  Future<PostModel?> getPostById(String pid) async {
    return await get(
      endpoint: '${ApiEndpoint.post}/$pid',
      fromJson: (json) => PostModel.fromJson(json),
    );
  }

  Future<PostModel?> createPost(PostModel data) async {
    return await post(
      endpoint: ApiEndpoint.post,
      body: data.toJson(),
      fromJson: (json) => PostModel.fromJson(json),
    );
  }

  Future<PostModel?> editPost(String pid, PostModel data) async {
    return await update(
      endpoint: '${ApiEndpoint.post}/$pid',
      body: data.toJson(),
      fromJson: (json) => PostModel.fromJson(json),
    );
  }

  Future<PostModel?> deletePost(String pid) async {
    return await delete(
      endpoint: '${ApiEndpoint.post}/$pid',
      fromJson: (json) => PostModel.fromJson(json),
    );
  }
}
