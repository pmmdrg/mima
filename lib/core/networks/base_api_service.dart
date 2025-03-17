import 'package:dio/dio.dart';
import 'package:mima_flutter/core/constants/api.dart';
import 'package:mima_flutter/core/errors/api_error.dart';

class BaseApiService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: ApiConstant.baseUrl,
    connectTimeout: ApiConstant.connectTimeout,
    receiveTimeout: ApiConstant.receiveTimeout,
    headers: ApiConstant.baseHeader,
  ));

  BaseApiService() {
    _dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
      return handler.next(options);
    }, onResponse: (response, handler) {
      return handler.next(response);
    }, onError: (error, handler) {
      return handler.next(error);
    }));
  }

  Future<T?> get<T>(String endpoint, T Function(dynamic json) fromJson) async {
    try {
      final response = await _dio.get(endpoint);
      return _handleResponse(response, fromJson);
    } catch (error) {
      throw Exception('${ApiError.fetchError} $error');
    }
  }

  Future<T?> post<T>(String endpoint, Map<String, dynamic> body,
      T Function(dynamic json) fromJson) async {
    try {
      final response = await _dio.post(endpoint, data: body);
      return _handleResponse(response, fromJson);
    } catch (error) {
      throw Exception('${ApiError.createError} $error');
    }
  }

  T? _handleResponse<T>(Response response, T Function(dynamic json) fromJson) {
    if (response.statusCode == 200) {
      return fromJson(response.data);
    } else {
      throw Exception('${ApiError.apiError} ${response.statusCode}');
    }
  }
}
