import 'package:mima_flutter/core/networks/services/post_api_service.dart';
import 'package:mima_flutter/data/repositories/post_repo.dart';
import 'package:mima_flutter/domain/entities/post.dart';
import 'package:mima_flutter/domain/usecases/post_usecase.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';

class PostCubit extends BaseCubit<BaseState<Post?>> {
  PostCubit() : super(null);

  static final PostRepo _postRepo = PostRepo(PostApiService());

  final GetPostByIdUseCase getPostByIdUseCase = GetPostByIdUseCase(_postRepo);
  final CreatePostUseCase createPostUseCase = CreatePostUseCase(_postRepo);
  final UpdatePostUseCase updatePostUseCase = UpdatePostUseCase(_postRepo);
  final DeletePostUseCase deletePostUseCase = DeletePostUseCase(_postRepo);

  Future<void> getPostByPostId(String postId) async {
    safeEmit(BaseState(initialState: initialState))
    safeEmit(await getPostByIdUseCase.execute(postId));
  }

  Future<void> createPost(Post entity) async {
    safeEmit(await createPostUseCase.execute(entity));
  }

  Future<void> updatePost(String postId, Post entity) async {
    safeEmit(await updatePostUseCase.execute(entity, postId));
  }

  Future<void> deletePost(String postId) async {
    safeEmit(await deletePostUseCase.execute(postId));
  }
}

class ListPostCubit extends BaseCubit<List<Post>> {
  ListPostCubit() : super([]);

  static final PostRepo _postRepo = PostRepo(PostApiService());

  final GetPostUseCase getPostUseCase = GetPostUseCase(_postRepo);

  Future<void> getAllPost() async {
    safeEmit(await getPostUseCase.execute());
  }
}
