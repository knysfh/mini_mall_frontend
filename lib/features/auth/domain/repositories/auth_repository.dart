import 'package:fpdart/fpdart.dart';
import 'package:mini_mall_frontend/core/messages/errors/app_error.dart';
import 'package:mini_mall_frontend/features/auth/domain/entities/user_token.dart';

abstract class AuthRepository {
  Future<Either<AppError, UserToken>> login({
    required String username,
    required String password,
    required String platform,
    required String deviceName,
  });

  Future<Either<AppError, UserToken>> register({
    required String username,
    required String password,
    required String platform,
    required String deviceName,
  });

  Future<Either<AppError, UserToken>> refreshToken();
}
