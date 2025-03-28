import 'package:mima_flutter/data/repositories/post_repo.dart';
import 'package:mima_flutter/domain/entities/post.dart';

class GetPostUseCase {
  const GetPostUseCase(this.postRepo);

  final PostRepo postRepo;

  Future<List<Post>> execute() async {
    return await postRepo.getAll() ?? [];
  }
}

class GetPostByIdUseCase {
  const GetPostByIdUseCase(this.postRepo);

  final PostRepo postRepo;

  Future<Post?> execute(String postId) async {
    return await postRepo.getById(postId);
  }
}

class CreatePostUseCase {
  const CreatePostUseCase(this.postRepo);

  final PostRepo postRepo;

  Future<Post?> execute(Post entity) async {
    return await postRepo.create(entity);
  }
}

class UpdatePostUseCase {
  const UpdatePostUseCase(this.postRepo);

  final PostRepo postRepo;

  Future<Post?> execute(Post entity, String postId) async {
    return await postRepo.update(entity, postId);
  }
}

class DeletePostUseCase {
  const DeletePostUseCase(this.postRepo);

  final PostRepo postRepo;

  Future<Post?> execute(String postId) async {
    return await postRepo.delete(postId);
  }
}
