import 'package:dio/dio.dart';

class BaseInterceptor extends Interceptor {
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
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final String curlCommand = _generateCurlCommand(options);
    print(curlCommand);
    super.onRequest(options, handler);
  }
}
