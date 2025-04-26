import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mima_flutter/core/configs/env_configs.dart';
import 'package:mima_flutter/core/constants/api.dart';
import 'package:mima_flutter/core/errors/api_error.dart';
import 'package:mima_flutter/core/networks/interceptors/base_interceptor.dart';
import 'package:mima_flutter/core/networks/services/socket_service.dart';
import 'package:mima_flutter/presentation/cubit/auth_cubit/auth_cubit.dart';

class BaseApiService {
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  final Dio _dio = Dio(BaseOptions(
    baseUrl: EnvConfigs.apiUrl,
    connectTimeout: ApiConstant.connectTimeout,
    receiveTimeout: ApiConstant.receiveTimeout,
    headers: ApiConstant.baseHeader,
  ));

  BaseApiService() {
    _dio.interceptors.addAll([
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final String? accessToken =
              await secureStorage.read(key: 'accessToken');

          if (accessToken != null) {
            options.headers['Authorization'] = 'Bearer $accessToken';
          }

          return handler.next(options);
        },
        onResponse: (response, handler) {
          return handler.next(response);
        },
        onError: (error, handler) async {
          if (error.response?.statusCode == 401) {
            final AuthCubit authCubit = AuthCubit();
            const FlutterSecureStorage secureStorage = FlutterSecureStorage();

            try {
              final String refreshToken =
                  await secureStorage.read(key: 'refreshToken') ?? '';

              if (refreshToken.isNotEmpty) {
                await authCubit.refreshAccessToken(refreshToken);
              }

              final RequestOptions options = error.requestOptions;
              final String? newAccessToken =
                  await secureStorage.read(key: 'accessToken');

              if (newAccessToken != null) {
                options.headers['Authorization'] = 'Bearer $newAccessToken';

                SocketService().reconnectSocket(newAccessToken);

                final Response clonedRequest = await _dio.fetch(options);

                return handler.resolve(clonedRequest);
              }

              await authCubit.logout();

              return handler.reject(error);
            } catch (_) {
              await authCubit.logout();

              return handler.reject(error);
            }
          }

          return handler.next(error);
        },
      ),
      BaseInterceptor(),
    ]);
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
      throw Exception(error);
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
      throw Exception(error);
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
      throw Exception(error);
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
      throw Exception(error);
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
