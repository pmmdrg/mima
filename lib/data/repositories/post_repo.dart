import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:mima_flutter/data/models/post_model.dart';
import 'package:mima_flutter/data/repositories/base_repo.dart';

class PostRepo extends BaseRepo<PostModel> {
  Future<List<PostModel>> getAllPost() async {
    try {
      String jsonString =
          await rootBundle.loadString('assets/data/post_mock.json');

      List<dynamic> data = json.decode(jsonString);

      return data.map((post) => PostModel.fromJson(post)).toList();
    } catch (error) {
      throw Exception('Failed to load posts');
    }
  }

  Future<List<PostModel>> getPostByUserId(int userId) async {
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
  Future<void> create(PostModel entity) {
    // TODO: implement create
    throw UnimplementedError();
  }

  @override
  Future<void> delete(String id) {
    // TODO: implement delete
    throw UnimplementedError();
  }

  @override
  Future<List<PostModel>> getAll() {
    // TODO: implement getAll
    throw UnimplementedError();
  }

  @override
  Future<PostModel> getById(String id) {
    // TODO: implement getById
    throw UnimplementedError();
  }

  @override
  Future<void> update(PostModel entity, String id) {
    // TODO: implement update
    throw UnimplementedError();
  }
}
