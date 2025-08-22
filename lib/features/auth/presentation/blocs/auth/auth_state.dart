import 'package:equatable/equatable.dart';
import 'package:mini_mall_frontend/core/messages/message.dart';

abstract class AuthState extends Equatable {
  final Message? message;

  const AuthState({this.message});

  @override
  List<Object?> get props => [message];
}

class AuthUnauthenticatedState extends AuthState {
  const AuthUnauthenticatedState({super.message});

  @override
  List<Object?> get props => [message];
}

class AuthLoadingState extends AuthState {}

class AuthLoginAnimationState extends AuthState {
  const AuthLoginAnimationState({super.message});

  @override
  List<Object?> get props => [message];
}

class AuthAuthenticatedState extends AuthState {
  const AuthAuthenticatedState({super.message});

  @override
  List<Object?> get props => [message];
}

class AuthAuthenticatedAfterLoginState extends AuthAuthenticatedState {
  const AuthAuthenticatedAfterLoginState({super.message});

  @override
  List<Object?> get props => [message];
}

class AuthAuthenticatedAfterRegisterState extends AuthAuthenticatedState {
  const AuthAuthenticatedAfterRegisterState({super.message});

  @override
  List<Object?> get props => [message];
}
