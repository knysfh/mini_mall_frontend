import 'package:equatable/equatable.dart';

abstract class ProfileEvents extends Equatable {
  const ProfileEvents();

  @override
  List<Object> get props => [];
}

class ProfileInitializeEvent extends ProfileEvents {}

class ProfileLogoutEvent extends ProfileEvents {}

class ProfileUpdateThemeEvent extends ProfileEvents {
  final String theme;

  const ProfileUpdateThemeEvent({required this.theme});

  @override
  List<Object> get props => [theme];
}

class ProfileUpdateLocaleEvent extends ProfileEvents {
  final String locale;

  const ProfileUpdateLocaleEvent({required this.locale});

  @override
  List<Object> get props => [locale];
}
