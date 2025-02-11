import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mima_flutter/models/post_model.dart';
import 'package:mima_flutter/repositories/post_repo.dart';

class AllPostCubit extends Cubit<List<PostModel>> {
  AllPostCubit() : super([]);

  PostRepo postRepo = PostRepo();

  Future<void> getAllPost() async {
    emit(await postRepo.getAllPost());
  }
}
