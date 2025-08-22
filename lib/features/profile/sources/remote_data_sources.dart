import 'package:dio/dio.dart';
import 'package:mini_mall_frontend/features/profile/data/models/profile_model.dart';

class ProfileRemoteDataSource {
  final Dio dio;

  const ProfileRemoteDataSource({required this.dio});

  Future<ProfileModel> getProfileInformation() async {
    // final url = Uri.parse('$baseUrl/users/me');

    // final response = await apiClient.get(
    //   url,
    // );

    return const ProfileModel(
      username: 'alon',
      locale: 'zh',
      theme: 'dark',
      otpBase32: null,
      otpAuthUrl: null,
      otpVerified: false,
      passwordIsExpired: false,
    );
  }
}
