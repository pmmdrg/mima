import 'package:mima_flutter/core/mixins/cubit_mixin.dart';
import 'package:mima_flutter/core/networks/services/post_api_service.dart';
import 'package:mima_flutter/data/repositories/post_repo.dart';
import 'package:mima_flutter/domain/entities/post.dart';
import 'package:mima_flutter/domain/usecases/post_usecase.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';

class PostCubit extends BaseCubit<BaseState<Post?>> with CubitMixin<Post?> {
  PostCubit() : super(BaseState(initialState: null));

  static final PostRepo _postRepo = PostRepo(PostApiService());

  final GetPostByIdUseCase _getPostByIdUseCase = GetPostByIdUseCase(_postRepo);
  final CreatePostUseCase _createPostUseCase = CreatePostUseCase(_postRepo);
  final UpdatePostUseCase _updatePostUseCase = UpdatePostUseCase(_postRepo);
  final DeletePostUseCase _deletePostUseCase = DeletePostUseCase(_postRepo);

  Future<void> getPostByPostId(String postId) async {
    cubitHandler(await _getPostByIdUseCase.execute(postId));
  }

  Future<void> createPost(Post entity) async {
    cubitHandler(await _createPostUseCase.execute(entity));
  }

  Future<void> updatePost(String postId, Post entity) async {
    cubitHandler(await _updatePostUseCase.execute(entity, postId));
  }

  Future<void> deletePost(String postId) async {
    cubitHandler(await _deletePostUseCase.execute(postId));
  }
}

class ListPostCubit extends BaseCubit<BaseState<List<Post>>>
    with CubitMixin<List<Post>> {
  ListPostCubit() : super(BaseState(initialState: []));

  static final PostRepo _postRepo = PostRepo(PostApiService());

  final GetPostUseCase _getPostUseCase = GetPostUseCase(_postRepo);

  Future<void> getAllPost() async {
    cubitHandler(await _getPostUseCase.execute());
  }
}
