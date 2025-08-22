import 'package:mini_mall_frontend/core/messages/errors/app_error.dart';

class AuthParsingError extends DataError {
  AuthParsingError()
    : super(messageKey: "Failed to parse authentication response.");
}
