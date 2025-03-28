import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:mima_flutter/core/errors/format_error.dart';

class NetworkUtil {
  static Map<String, dynamic> parseDioResponse(Response response) {
    try {
      return jsonDecode(response.toString());
    } catch (e) {
      return {'error': FormatError.jsonFormatError};
    }
  }

  static bool isNetworkError(DioException error) {
    return error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout ||
        error.type == DioExceptionType.connectionError;
  }

  static Map<String, String> getDefaultHeaders({String? token}) {
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  static void logDioError(DioException error) {
    if (kDebugMode) {
      print('Dio Error: ${error.message}');

      if (error.response != null) {
        print('Response Data: ${error.response?.data}');
      }
    }
  }

  static bool isUnauthorized(DioException error) {
    return error.response?.statusCode == 401;
  }

  static String encodeQueryParameters(Map<String, dynamic> params) {
    return params.entries
        .map((param) =>
            '${Uri.encodeComponent(param.key)}=${Uri.encodeComponent(param.value.toString())}')
        .join('&');
  }

  static String buildUrlWithParams(
      String baseUrl, Map<String, dynamic> params) {
    final queryString = encodeQueryParameters(params);
    return '$baseUrl?$queryString';
  }
}
