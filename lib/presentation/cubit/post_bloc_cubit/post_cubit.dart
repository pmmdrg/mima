import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mima_flutter/data/models/post_model.dart';
import 'package:mima_flutter/data/repositories/post_repo.dart';

class SinglePostCubit extends Cubit<PostModel> {
  SinglePostCubit() : super(PostModel());

  PostRepo postRepo = PostRepo();

  Future<void> getPostByPostId(int postId) async {}
}

class MultiPostCubit extends Cubit<List<PostModel>> {
  MultiPostCubit() : super([]);

  PostRepo postRepo = PostRepo();

  Future<void> getAllPost() async {
    emit(await postRepo.getAllPost());
  }

  Future<void> getPostByUserId(int userId) async {
    emit(await postRepo.getPostByUserId(userId));
  }
}
