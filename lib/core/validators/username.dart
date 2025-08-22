import 'package:formz/formz.dart';
import 'package:mini_mall_frontend/core/messages/errors/app_error.dart';
import 'package:mini_mall_frontend/features/auth/domain/errors/domain_error.dart';

class Username extends FormzInput<String, AppError> {
  const Username.pure() : super.pure('');

  const Username.dirty([super.value = '']) : super.dirty();

  @override
  AppError? validator(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    final RegExp pattern = RegExp(r'^[a-zA-Z0-9]([._-]?[a-zA-Z0-9]+)*$');
    // Length check (example: min 3, max 20)
    if (value.length < 3 || value.length > 20) {
      return AuthUsernameWrongSizeDomainError();
    }
    // Regex pattern check
    if (pattern.hasMatch(value)) {
      return null;
    }

    return AuthUsernameNotRespectingRulesDomainError();
  }
}
