import 'package:equatable/equatable.dart';
import 'package:mini_mall_frontend/core/validators/confirmed_password.dart';
import 'package:mini_mall_frontend/core/validators/password.dart';
import 'package:mini_mall_frontend/core/validators/username.dart';

final class RegisterFormState extends Equatable {
  const RegisterFormState({
    this.username = const Username.pure(),
    this.password = const Password.pure(),
    this.confirmedPassword = const ConfirmedPassword.pure(),
    this.isPasswordObscured = true,
    this.isConfirmPasswordObscured = true,
    this.isValid = true,
    this.errorMessage,
  });

  final Username username;
  final Password password;
  final ConfirmedPassword confirmedPassword;
  final bool isPasswordObscured;
  final bool isConfirmPasswordObscured;
  final bool isValid;
  final String? errorMessage;

  @override
  List<Object?> get props => [
    username,
    password,
    confirmedPassword,
    isPasswordObscured,
    isConfirmPasswordObscured,
    isValid,
    errorMessage,
  ];

  RegisterFormState copyWith({
    Username? username,
    Password? password,
    ConfirmedPassword? confirmedPassword,
    bool? isPasswordObscured,
    bool? isConfirmPasswordObscured,
    bool? isValid,
    String? errorMessage,
  }) {
    return RegisterFormState(
      username: username ?? this.username,
      password: password ?? this.password,
      confirmedPassword: confirmedPassword ?? this.confirmedPassword,
      isPasswordObscured: isPasswordObscured ?? this.isPasswordObscured,
      isConfirmPasswordObscured:
          isConfirmPasswordObscured ?? this.isConfirmPasswordObscured,
      isValid: isValid ?? this.isValid,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
