import 'package:equatable/equatable.dart';

sealed class RegisterFormEvent extends Equatable {
  const RegisterFormEvent();

  @override
  List<Object?> get props => [];
}

class RegisterFormUsernameChangedEvent extends RegisterFormEvent {
  final String username;

  const RegisterFormUsernameChangedEvent(this.username);

  @override
  List<Object?> get props => [username];
}

class RegisterFormPasswordChangedEvent extends RegisterFormEvent {
  final String password;

  const RegisterFormPasswordChangedEvent(this.password);

  @override
  List<Object?> get props => [password];
}

class RegisterFormConfirmPasswordChangedEvent extends RegisterFormEvent {
  final String confirmPassword;

  const RegisterFormConfirmPasswordChangedEvent(this.confirmPassword);

  @override
  List<Object?> get props => [confirmPassword];
}

class RegisterFormPasswordVisibilityToggledEvent extends RegisterFormEvent {}

class RegisterFormConfirmPasswordVisibilityToggledEvent
    extends RegisterFormEvent {}
