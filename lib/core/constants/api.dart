class ApiConstant {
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
  static const String message = '/messages';
  static const String room = '/rooms';
  static const String upload = '/upload';
}

class ApiMimaCode {
  static const invalidEmail = 'INVALID_EMAIL';
  static const invalidPassword = 'INVALID_PASSWORD';
  static const emailExisted = 'EMAIL_EXISTED';
  static const userNotFound = 'USER_NOT_FOUND';
  static const tokenExpired = 'TOKEN_EXPIRED';
  static const unauthorized = 'UNAUTHORIZED';
  static const forbidden = 'FORBIDDEN';
  static const fieldRequired = 'FIELD_REQUIRED';
  static const tooShort = 'TOO_SHORT';
  static const tooLong = 'TOO_LONG';
  static const invalidFormat = 'INVALID_FORMAT';
  static const usernameTaken = 'USERNAME_TAKEN';
  static const cannotFollowSelf = 'CANNOT_FOLLOW_SELF';
  static const alreadyFollowing = 'ALREADY_FOLLOWING';
  static const notFollowing = 'NOT_FOLLOWING';
  static const invalidImageFormat = 'INVALID_IMAGE_FORMAT';
  static const fileTooLarge = 'FILE_TOO_LARGE';
  static const postNotFound = 'POST_NOT_FOUND';
  static const commentTooLong = 'COMMENT_TOO_LONG';
  static const unknown = 'UNKNOWN_ERROR';
  static const roomNotFound = 'ROOM_NOT_FOUND';
  static const userNotInRoom = 'USER_NOT_IN_ROOM';
  static const messageEmpty = 'MESSAGE_EMPTY';
  static const sendFailed = 'SEND_FAILED';
  static const internalError = 'INTERNAL_ERROR';
  static const notImplemented = 'NOT_IMPLEMENTED';
  static const rateLimited = 'RATE_LIMITED';
  static const maintenanceMode = 'MAINTENANCE_MODE';
  static const confirmPasswordDoesNotMatch = 'CONFIRM_PASSWORD_DOES_NOT_MATCH';
  static const canNotFindAccount = 'CAN_NOT_FIND_ACCOUNT';
  static const invalidCredentials = 'INVALID_CREDENTIALS';
  static const invalidToken = 'INVALID_TOKEN';
  static const noFile = 'NO_FILE';
}
