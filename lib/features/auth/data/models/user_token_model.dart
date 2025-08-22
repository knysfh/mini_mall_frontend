import 'package:equatable/equatable.dart';

class UserTokenModel extends Equatable {
  final String accessToken;
  final String refreshToken;
  final List<String>? recoveryCodes;

  const UserTokenModel({
    required this.accessToken,
    required this.refreshToken,
    required this.recoveryCodes,
  });

  factory UserTokenModel.fromJson(Map<String, dynamic> json) {
    return UserTokenModel(
      accessToken: json['accessToken'],
      refreshToken: json['refreshToken'],
      recoveryCodes: json.containsKey('recoveryCodes')
          ? List<String>.from(json['recovery_codes'] as List)
          : null,
    );
  }

  @override
  List<Object?> get props => [accessToken, refreshToken, recoveryCodes];
}
