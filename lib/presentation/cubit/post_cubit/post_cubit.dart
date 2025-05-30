import 'package:mima_flutter/core/mixins/cubit_mixin.dart';
import 'package:mima_flutter/core/networks/services/post_api_service.dart';
import 'package:mima_flutter/data/repositories/post_repo.dart';
import 'package:mima_flutter/domain/entities/post/post.dart';
import 'package:mima_flutter/domain/usecases/post_usecase.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';

class PostCubit extends BaseCubit<Post?> with CubitMixin<Post?> {
  PostCubit() : super(BaseState(value: null, status: StateStatus.initial));

  static final PostRepo _postRepo = PostRepo(PostApiService());

  final GetPostByIdUseCase _getPostByIdUseCase = GetPostByIdUseCase(_postRepo);
  final CreatePostUseCase _createPostUseCase = CreatePostUseCase(_postRepo);
  final UpdatePostUseCase _updatePostUseCase = UpdatePostUseCase(_postRepo);
  final DeletePostUseCase _deletePostUseCase = DeletePostUseCase(_postRepo);

  void getPostByPostId(String postId) {
    cubitHandler(_getPostByIdUseCase.execute(postId));
  }

  void createPost(String accountId, String content, String? imageUrl) {
    cubitHandler(_createPostUseCase.execute(accountId, content, imageUrl));
  }

  void updatePost(String postId, Post entity) {
    cubitHandler(_updatePostUseCase.execute(entity, postId));
  }

  void deletePost(String postId) {
    cubitHandler(_deletePostUseCase.execute(postId));
  }
}

class ListPostCubit extends BaseCubit<List<Post>>
    with ListCubitMixin<List<Post>> {
  ListPostCubit() : super(BaseState(value: [], status: StateStatus.initial));

  static final PostRepo _postRepo = PostRepo(PostApiService());

  final GetPostUseCase _getPostUseCase = GetPostUseCase(_postRepo);

  void getAllPost() {
    cubitHandler(_getPostUseCase.execute(1));
  }

  @override
  void loadMore() {
    cubitHandler(_getPostUseCase.execute(state.page), addToPrevState: true);
  }
}
