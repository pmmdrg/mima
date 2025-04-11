class ApiConstant {
  // static const String baseUrl = 'http://localhost:3000';
  static const String baseUrl = 'https://mima-nest.onrender.com';
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
  static const Map<String, String> baseHeader = {
    'Content-Type': 'application/json'
  };
}

class ApiEndpoint {
  static const String auth = '/auth';
  static const String user = '/users';
  static const String post = '/posts';
  static const String account = '/accounts';
  static const String chat = '/chat';
}
