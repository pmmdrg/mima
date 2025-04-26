import 'package:mima_flutter/data/repositories/post_repo.dart';
import 'package:mima_flutter/domain/entities/post/post.dart';

class GetPostUseCase {
  const GetPostUseCase(this._postRepo);

  final PostRepo _postRepo;

  Future<List<Post>> execute(int page) async {
    return await _postRepo.getAll(page);
  }
}

class GetPostByIdUseCase {
  const GetPostByIdUseCase(this._postRepo);

  final PostRepo _postRepo;

  Future<Post?> execute(String postId) async {
    return await _postRepo.getById(postId);
  }
}

class CreatePostUseCase {
  const CreatePostUseCase(this._postRepo);

  final PostRepo _postRepo;

  Future<Post?> execute(Post entity) async {
    return await _postRepo.create(entity);
  }
}

class UpdatePostUseCase {
  const UpdatePostUseCase(this._postRepo);

  final PostRepo _postRepo;

  Future<Post?> execute(Post entity, String postId) async {
    return await _postRepo.update(entity, postId);
  }
}

class DeletePostUseCase {
  const DeletePostUseCase(this._postRepo);

  final PostRepo _postRepo;

  Future<Post?> execute(String postId) async {
    return await _postRepo.delete(postId);
  }
}
