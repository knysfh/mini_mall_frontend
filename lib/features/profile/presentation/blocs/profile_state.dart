import 'package:equatable/equatable.dart';
import 'package:mini_mall_frontend/core/messages/message.dart';
import 'package:mini_mall_frontend/features/profile/domain/entities/profile.dart';

abstract class ProfileState extends Equatable {
  final Message? message;
  final Profile profile;

  const ProfileState({this.message, required this.profile});

  @override
  List<Object?> get props => [message, profile];
}

class ProfileLoading extends ProfileState {
  const ProfileLoading({super.message, required super.profile});
}

class ProfileAuthenticated extends ProfileState {
  const ProfileAuthenticated({required super.profile, super.message});
}
