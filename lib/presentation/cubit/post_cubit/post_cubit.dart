import 'package:mima_flutter/core/networks/services/post_api_service.dart';
import 'package:mima_flutter/data/models/post_model.dart';
import 'package:mima_flutter/data/repositories/post_repo.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';

class PostCubit extends BaseCubit<PostModel?> {
  PostCubit() : super(PostModel());

  PostRepo postRepo = PostRepo(PostApiService());

  Future<void> getPostByPostId(String postId) async {
    safeEmit(await postRepo.getById(postId));
  }

  Future<void> createPost(PostModel entity) async {
    safeEmit(await postRepo.create(entity));
  }

  Future<void> updatePost(String postId, PostModel entity) async {
    safeEmit(await postRepo.update(entity, postId));
  }

  Future<void> deletePost(String postId) async {
    safeEmit(await postRepo.delete(postId));
  }
}

class ListPostCubit extends BaseCubit<List<PostModel>?> {
  ListPostCubit() : super([]);

  PostRepo postRepo = PostRepo(PostApiService());

  Future<void> getAllPost() async {
    safeEmit(await postRepo.getAll());
  }
}
