import 'package:mima_flutter/core/constants/api.dart';
import 'package:mima_flutter/core/networks/services/base_api_service.dart';
import 'package:mima_flutter/data/models/post_model.dart';

class PostApiService extends BaseApiService {
  Future<List<PostModel>?> getAllPost(int page) async {
    return await get(
      endpoint: ApiEndpoint.post,
      queries: {'page': page},
      fromJson: (json) => (json['data'] as List)
          .map<PostModel>((element) => PostModel.fromJson(element))
          .toList(),
    );
  }

  Future<PostModel?> getPostById(String postId) async {
    return await get(
      endpoint: ApiEndpoint.post,
      params: postId,
      fromJson: (json) => PostModel.fromJson(json),
    );
  }

  Future<PostModel?> getPostByAccountId(String accountId) async {
    return await get(
      endpoint: '${ApiEndpoint.post}/account',
      params: accountId,
      fromJson: (json) => PostModel.fromJson(json),
    );
  }

  Future<PostModel?> createPost(
      String accountId, String content, String? imageUrl) async {
    return await post(
      endpoint: ApiEndpoint.post,
      body: {
        'accountId': accountId,
        'content': content,
        'imageUrl': imageUrl,
      },
      fromJson: (json) => PostModel.fromJson(json),
    );
  }

  Future<PostModel?> editPost(String postId, PostModel data) async {
    return await update(
      endpoint: ApiEndpoint.post,
      params: postId,
      body: data.toJson(),
      fromJson: (json) => PostModel.fromJson(json),
    );
  }

  Future<PostModel?> deletePost(String postId) async {
    return await delete(
      endpoint: ApiEndpoint.post,
      params: postId,
      fromJson: (json) => PostModel.fromJson(json),
    );
  }
}
