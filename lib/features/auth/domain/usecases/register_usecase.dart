import 'package:fpdart/fpdart.dart';
import 'package:mini_mall_frontend/core/messages/errors/app_error.dart';
import 'package:mini_mall_frontend/features/auth/data/storage/token_storage.dart';
import 'package:mini_mall_frontend/features/auth/domain/entities/user_token.dart';
import 'package:mini_mall_frontend/features/auth/domain/repositories/auth_repository.dart';

class RegisterUsecase {
  final AuthRepository antuRespoitory;

  RegisterUsecase(this.antuRespoitory);

  Future<Either<AppError, UserToken>> call(
    String username,
    String password,
    String platform,
    String deviceName,
  ) async {
    final result = await antuRespoitory.register(
      username: username,
      password: password,
      platform: platform,
      deviceName: deviceName,
    );

    await result.fold((_) async {}, (userToken) async {
      await TokenStorage().saveTokens(
        userToken.accessToken,
        userToken.refreshToken,
      );
    });
    return result;
  }
}
