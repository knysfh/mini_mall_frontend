import 'package:fpdart/fpdart.dart';
import 'package:logger/web.dart';
import 'package:mini_mall_frontend/core/messages/errors/app_error.dart';
import 'package:mini_mall_frontend/features/auth/data/models/user_token_request_model.dart';
import 'package:mini_mall_frontend/features/auth/data/sources/remote_data_sources.dart';
import 'package:mini_mall_frontend/features/auth/data/storage/token_storage.dart';
import 'package:mini_mall_frontend/features/auth/domain/entities/user_token.dart';
import 'package:mini_mall_frontend/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final logger = Logger();
  final TokenStorage tokenStorage;

  AuthRepositoryImpl(this.remoteDataSource, this.tokenStorage);

  @override
  Future<Either<AppError, UserToken>> register({
    required String username,
    required String password,
    required String platform,
    required String deviceName,
  }) async {
    final result = await remoteDataSource.register(
      RegisterUserRequestModel(
        username: username,
        password: password,
        platform: platform,
        deviceName: deviceName,
      ),
    );

    return result.fold(
      (appError) {
        return Left(appError);
      },
      (userTokenModel) {
        return Right(
          UserToken(
            accessToken: userTokenModel.accessToken,
            refreshToken: userTokenModel.refreshToken,
          ),
        );
      },
    );
  }

  @override
  Future<Either<AppError, UserToken>> login({
    required String username,
    required String password,
    required String platform,
    required String deviceName,
  }) async {
    final result = await remoteDataSource.login(
      LoginUserRequestModel(
        username: username,
        password: password,
        platform: platform,
        deviceName: deviceName,
      ),
    );
    return result.fold(
      (appError) {
        return Left(appError);
      },
      (userTokenModel) {
        return Right(
          UserToken(
            accessToken: userTokenModel.accessToken,
            refreshToken: userTokenModel.refreshToken,
          ),
        );
      },
    );
  }

  @override
  Future<Either<AppError, UserToken>> refreshToken() async {
    final refreshToken = await tokenStorage.getRefreshToken();
    if (refreshToken == null) {
      return Left(UnauthorizedDomainError());
    }

    final userTokenModel = await remoteDataSource.refreshToken(refreshToken);
    return userTokenModel.fold(
      (appError) {
        return Left(appError);
      },
      (userTokenModel) {
        return Right(
          UserToken(
            accessToken: userTokenModel.accessToken,
            refreshToken: userTokenModel.refreshToken,
          ),
        );
      },
    );
  }
}
