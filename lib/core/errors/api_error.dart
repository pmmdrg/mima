class ApiError implements Exception {
  ApiError(this.statusCode, this.code, this.message);

  final int statusCode;
  final String message;
  final String code;

  @override
  String toString() {
    return 'Api Error: $message (code: $code, status code: $statusCode)!!!';
  }
}
