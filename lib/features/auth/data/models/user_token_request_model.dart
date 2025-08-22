class RegisterUserRequestModel {
  final String username;
  final String password;
  final String platform;
  final String deviceName;

  const RegisterUserRequestModel({
    required this.username,
    required this.password,
    required this.platform,
    required this.deviceName,
  });

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'password': password,
      'platform': platform,
      'deviceName': deviceName,
    };
  }
}

class LoginUserRequestModel {
  final String username;
  final String password;
  final String platform;
  final String deviceName;

  const LoginUserRequestModel({
    required this.username,
    required this.password,
    required this.platform,
    required this.deviceName,
  });

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'password': password,
      'platform': platform,
      'deviceName': deviceName,
    };
  }
}
