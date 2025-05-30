import 'package:mima_flutter/core/networks/services/post_api_service.dart';
import 'package:mima_flutter/data/models/post_model.dart';
import 'package:mima_flutter/data/repositories/base_repo.dart';
import 'package:mima_flutter/domain/entities/post/post.dart';

class PostRepo extends BaseRepo<Post> {
  PostRepo(this._postApiService);

  final PostApiService _postApiService;

  Future<Post?> createPost(
      String accountId, String content, String? imageUrl) async {
    final PostModel? data =
        await _postApiService.createPost(accountId, content, imageUrl);

    return data?.toEntity();
  }

  @override
  Future<Post?> delete(String postId) async {
    final PostModel? data = await _postApiService.deletePost(postId);

    return data?.toEntity();
  }

  @override
  Future<List<Post>> getAll(int page) async {
    final List<PostModel>? data = await _postApiService.getAllPost(page);

    return data?.map((post) => post.toEntity()).toList() ?? [];
  }

  @override
  Future<Post?> getById(String postId) async {
    final PostModel? data = await _postApiService.getPostById(postId);

    return data?.toEntity();
  }

  @override
  Future<Post?> update(Post entity, String postId) async {
    final PostModel? data =
        await _postApiService.editPost(postId, PostModel.fromEntity(entity));

    return data?.toEntity();
  }

  @override
  Future<Post?> create(Post entity) {
    // TODO: implement create
    throw UnimplementedError();
  }
}
