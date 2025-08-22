import 'package:formz/formz.dart';
import 'package:mini_mall_frontend/core/messages/errors/app_error.dart';
import 'package:mini_mall_frontend/features/auth/domain/errors/domain_error.dart';

class ConfirmedPassword extends FormzInput<String, AppError> {
  final String originalPassword;

  const ConfirmedPassword.pure() : originalPassword = '', super.pure('');

  const ConfirmedPassword.dirty({this.originalPassword = '', String value = ''})
    : super.dirty(value);

  @override
  AppError? validator(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    if (value != originalPassword) {
      return AuthPasswordsDoNotMatchDomainError();
    }
    return null;
  }
}
