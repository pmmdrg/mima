import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:mima_flutter/core/networks/services/post_api_service.dart';
import 'package:mima_flutter/data/models/post_model.dart';
import 'package:mima_flutter/data/repositories/base_repo.dart';

class PostRepo extends BaseRepo<PostModel> {
  PostRepo(this._postApiService);

  final PostApiService _postApiService;

  Future<List<PostModel>> getPostByUserId(String userId) async {
    try {
      String jsonString =
          await rootBundle.loadString('assets/data/post_mock.json');

      List<dynamic> data = json.decode(jsonString);

      return data
          .map((post) => PostModel.fromJson(post))
          .where((post) => post.account?.accountId == userId)
          .toList();
    } catch (error) {
      throw Exception('Failed to load posts');
    }
  }

  @override
  Future<PostModel?> create(PostModel entity) async {
    return await _postApiService.createPost(entity);
  }

  @override
  Future<PostModel?> delete(String pid) async {
    return await _postApiService.deletePost(pid);
  }

  @override
  Future<List<PostModel>?> getAll() async {
    return await _postApiService.getAllPost();
  }

  @override
  Future<PostModel?> getById(String pid) async {
    return await _postApiService.getPostById(pid);
  }

  @override
  Future<PostModel?> update(PostModel entity, String pid) async {
    return await _postApiService.editPost(pid, entity);
  }
}
