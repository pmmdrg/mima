import 'package:dio/dio.dart';
import 'package:mima_flutter/core/configs/env_configs.dart';
import 'package:mima_flutter/core/constants/api.dart';
import 'package:mima_flutter/core/errors/api_error.dart';
import 'package:mima_flutter/core/networks/interceptors/base_interceptor.dart';

class BaseApiService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: EnvConfigs.apiUrl,
    connectTimeout: ApiConstant.connectTimeout,
    receiveTimeout: ApiConstant.receiveTimeout,
    headers: ApiConstant.baseHeader,
  ));

  BaseApiService() {
    _dio.interceptors.add(BaseInterceptor(dio: _dio));
  }

  Future<T?> get<T>({
    required String endpoint,
    Map<String, dynamic> queries = const {},
    String params = '',
    required T Function(dynamic json) fromJson,
  }) async {
    try {
      String queryString = queries.entries
          .map((query) =>
              '${Uri.encodeComponent(query.key)}=${Uri.encodeComponent(query.value.toString())}')
          .join('&');
      String urlWithQueryAndParam =
          '$endpoint${params.isNotEmpty ? '/$params' : ''}${queryString.isNotEmpty ? '?$queryString' : ''}';
      final response = await _dio.get(urlWithQueryAndParam);

      return _handleResponse(response, fromJson);
    } catch (error) {
      print(error);
      return null;
    }
  }

  Future<T?> post<T>({
    required String endpoint,
    Map<String, dynamic>? body,
    required T Function(dynamic json) fromJson,
  }) async {
    try {
      final response = await _dio.post(endpoint, data: body);
      return _handleResponse(response, fromJson);
    } catch (error) {
      print(error);
      return null;
    }
  }

  Future<T?> update<T>({
    required String endpoint,
    String params = '',
    Map<String, dynamic>? body,
    required T Function(dynamic json) fromJson,
  }) async {
    try {
      final response = await _dio
          .put(params.isNotEmpty ? '$endpoint/$params' : endpoint, data: body);
      return _handleResponse(response, fromJson);
    } catch (error) {
      print(error);
      return null;
    }
  }

  Future<T?> delete<T>({
    required String endpoint,
    String params = '',
    required T Function(dynamic json) fromJson,
  }) async {
    try {
      final response =
          await _dio.delete(params.isNotEmpty ? '$endpoint/$params' : endpoint);
      return _handleResponse(response, fromJson);
    } catch (error) {
      print(error);
      return null;
    }
  }

  T? _handleResponse<T>(Response response, T Function(dynamic json) fromJson) {
    if (response.statusCode == 200 || response.statusCode == 201) {
      if (response.data.toString().isEmpty) {
        return null;
      }

      return fromJson(response.data);
    } else {
      try {
        throw ApiError(response.statusCode ?? 500, response.data['code'],
            response.data['message'] ?? 'UnknownError');
      } catch (_) {
        throw ApiError(
            response.statusCode ?? 500, 'UNKNOWN', 'Unexpected Error');
      }
    }
  }
}
