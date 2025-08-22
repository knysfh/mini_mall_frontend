import 'package:equatable/equatable.dart';

class Profile extends Equatable {
  final String theme;
  final String locale;

  const Profile({required this.theme, required this.locale});

  factory Profile.initial() {
    return Profile(theme: 'light', locale: 'en');
  }

  @override
  List<Object?> get props => [theme, locale];
}
