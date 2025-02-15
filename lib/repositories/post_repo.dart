import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:mima_flutter/models/post_model.dart';

class PostRepo {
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
}
