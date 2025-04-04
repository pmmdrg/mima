import 'package:jwt_decoder/jwt_decoder.dart';

class AppUtils {
  static Map<String, dynamic> extractUserData(String accessToken) {
    return JwtDecoder.decode(accessToken);
  }
}
