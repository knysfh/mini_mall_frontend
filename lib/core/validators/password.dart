import 'package:formz/formz.dart';
import 'package:mini_mall_frontend/core/messages/errors/app_error.dart';
import 'package:mini_mall_frontend/features/auth/domain/errors/domain_error.dart';

class Password extends FormzInput<String, AppError> {
  const Password.pure() : super.pure('');

  const Password.dirty([super.value = '']) : super.dirty();

  @override
  AppError? validator(String? value) {
    if (value!.isEmpty) {
      return null;
    }
    if (value.length < 8) {
      return AuthPasswordTooShortDomainError();
    }

    bool hasLetter = value.contains(RegExp(r'[A-Za-z]'));
    bool hasDigit = value.contains(RegExp(r'\d'));
    bool hasSpecial = value.contains(RegExp(r'[@$!%*?&_]'));
    bool validCharacters = value.contains(RegExp(r'^[A-Za-z\d@$!%*?&_]+$'));

    if (hasLetter && hasDigit && hasSpecial && validCharacters) {
      return null;
    }

    return AuthPasswordNotComplexEnoughDomainError();
  }
}
