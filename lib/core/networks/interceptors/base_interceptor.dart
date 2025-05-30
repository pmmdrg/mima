import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:mima_flutter/core/mixins/app_mixin.dart';
import 'package:mima_flutter/core/networks/services/socket_service.dart';
import 'package:mima_flutter/presentation/cubit/app_cubits.dart';

class BaseInterceptor extends Interceptor with AppMixin {
  BaseInterceptor({required this.dio});

  final Dio dio;

  String _generateCurlCommand(RequestOptions options) {
    final StringBuffer buffer =
        StringBuffer("curl -X ${options.method} '${options.uri}'");

    options.headers.forEach((key, value) => buffer.write(" -H '$key: $value'"));

    if (options.data != null && options.data is Map<String, dynamic>) {
      buffer.write(
          " --data '${jsonEncode(options.data as Map<String, dynamic>)}'");
    }

    return buffer.toString();
  }

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final String accessToken = await getAccessToken();

    if (accessToken.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }

    final String curlCommand = _generateCurlCommand(options);

    if (kDebugMode) {
      print(curlCommand);
    }

    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    return handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      try {
        final String refreshToken = await getRefreshToken();

        if (refreshToken.isNotEmpty) {
          await AppCubits.authCubit.refreshAccessToken(refreshToken);
        }

        final RequestOptions options = err.requestOptions;
        final String newAccessToken = await getAccessToken();

        if (newAccessToken.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $newAccessToken';

          SocketService().reconnectSocket(newAccessToken);

          final Response clonedRequest = await dio.fetch(options);

          return handler.resolve(clonedRequest);
        }

        await AppCubits.authCubit.logout();

        return handler.reject(err);
      } catch (_) {
        await AppCubits.authCubit.logout();

        return handler.reject(err);
      }
    }

    return handler.next(err);
  }
}
