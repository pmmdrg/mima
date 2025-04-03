import 'package:mima_flutter/presentation/cubit/base_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';

class AuthCubit extends BaseCubit<BaseState<bool>> {
  AuthCubit() : super(BaseState(initialState: false));

  static final AuthRepo _authRepo = AuthRepo(AuthApiService());

  final GetPostByIdUseCase getPostByIdUseCase = GetPostByIdUseCase(_postRepo);
  final CreatePostUseCase createPostUseCase = CreatePostUseCase(_postRepo);
  final UpdatePostUseCase updatePostUseCase = UpdatePostUseCase(_postRepo);
  final DeletePostUseCase deletePostUseCase = DeletePostUseCase(_postRepo);

  Future<void> getPostByPostId(String postId) async {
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
