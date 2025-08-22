import 'package:equatable/equatable.dart';
import 'package:mini_mall_frontend/core/messages/message.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthInitializeEvent extends AuthEvent {}

class AuthLogoutEvent extends AuthEvent {
  final Message? message;

  const AuthLogoutEvent({this.message});

  @override
  List<Object?> get props => [message];
}

class AuthRegisterEvent extends AuthEvent {
  final String username;
  final String password;
  final String platform;
  final String deviceName;

  const AuthRegisterEvent({
    required this.username,
    required this.password,
    required this.platform,
    required this.deviceName,
  });

  @override
  List<Object> get props => [username, password, platform, deviceName];
}

class AuthLoginEvent extends AuthEvent {
  final String username;
  final String password;
  final String platform;
  final String deviceName;

  const AuthLoginEvent({
    required this.username,
    required this.password,
    required this.platform,
    required this.deviceName,
  });

  @override
  List<Object?> get props => [username, password, platform, deviceName];
}

class AuthSessionExpiredEvent extends AuthEvent {
  const AuthSessionExpiredEvent();
}

class AuthLoginAnimationCompletedEvent extends AuthEvent {}
