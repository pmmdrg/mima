import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mima_flutter/core/networks/services/socket_service.dart';
import 'package:mima_flutter/presentation/cubit/auth_cubit/auth_cubit.dart';

class BaseInterceptor extends Interceptor {
  BaseInterceptor({required this.dio});

  final Dio dio;

  String _generateCurlCommand(RequestOptions options) {
    final StringBuffer buffer =
        StringBuffer("curl -X ${options.method} '${options.uri}'");

    options.headers.forEach((key, value) => buffer.write(" -H '$key: $value'"));

    if (options.data != null) {
      buffer.write(" --data '${options.data}'");
    }

    return buffer.toString();
  }

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    const FlutterSecureStorage secureStorage = FlutterSecureStorage();

    final String? accessToken = await secureStorage.read(key: 'accessToken');

    if (accessToken != null) {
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
      final AuthCubit authCubit = AuthCubit();
      const FlutterSecureStorage secureStorage = FlutterSecureStorage();

      try {
        final String refreshToken =
            await secureStorage.read(key: 'refreshToken') ?? '';

        if (refreshToken.isNotEmpty) {
          await authCubit.refreshAccessToken(refreshToken);
        }

        final RequestOptions options = err.requestOptions;
        final String? newAccessToken =
            await secureStorage.read(key: 'accessToken');

        if (newAccessToken != null) {
          options.headers['Authorization'] = 'Bearer $newAccessToken';

          SocketService().reconnectSocket(newAccessToken);

          final Response clonedRequest = await dio.fetch(options);

          return handler.resolve(clonedRequest);
        }

        await authCubit.logout();

        return handler.reject(err);
      } catch (_) {
        await authCubit.logout();

        return handler.reject(err);
      }
    }

    return handler.next(err);
  }
}
