import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mini_mall_frontend/core/messages/errors/app_error.dart';
import 'package:mini_mall_frontend/features/auth/data/errors/data_error.dart';
import 'package:mini_mall_frontend/features/auth/data/models/user_token_model.dart';
import 'package:mini_mall_frontend/features/auth/data/models/user_token_request_model.dart';
import 'package:mini_mall_frontend/features/auth/domain/errors/domain_error.dart';

class AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSource({required this.dio});

  Future<Either<AppError, UserTokenModel>> register(
    RegisterUserRequestModel registerUserRequestModel,
  ) async {
    final response = await dio.post(
      '/auth/register',
      data: registerUserRequestModel.toJson(),
    );

    final jsonBody = response.data;
    final responseCode = jsonBody['code'] as String;

    if (response.statusCode == 201) {
      if (responseCode == "USER_REGISTERED") {
        return Right(UserTokenModel.fromJson(jsonBody));
      }
      return Left(AuthParsingError());
    }

    if (response.statusCode == 401) {
      if (responseCode == "PASSWORD_TOO_SHORT") {
        return Left(AuthPasswordTooShortDomainError());
      }
      if (responseCode == "PASSWORD_TOO_WEAK") {
        return Left(AuthPasswordNotComplexEnoughDomainError());
      }
      if (responseCode == 'USERNAME_WRONG_SIZE') {
        return Left(AuthUsernameWrongSizeDomainError());
      }
      if (responseCode == 'USERNAME_NOT_RESPECTING_RULES') {
        return Left(AuthUsernameNotRespectingRulesDomainError());
      }
    }
    if (response.statusCode == 409) {
      if (responseCode == 'USER_ALREADY_EXISTS') {
        return Left(AuthUserAlreadyExistingDomainError());
      }
    }

    if (response.statusCode == 500) {
      return Left(InternalServerDataError());
    }

    return Left(UnknownDomainError());
  }

  Future<Either<AppError, UserTokenModel>> login(
    LoginUserRequestModel loginUserRequestModel,
  ) async {
    try {
      final response = await dio.post(
        '/auth/login',
        data: loginUserRequestModel.toJson(),
      );

      final jsonBody = response.data;
      final responseCode = jsonBody['code'] as String;

      if (response.statusCode == 200) {
        if (responseCode == "USER_LOGGED_IN") {
          return Right(UserTokenModel.fromJson(jsonBody));
        }
        return Left(AuthParsingError());
      }

      if (response.statusCode == 401) {
        if (responseCode == "INVALID_USERNAME_OR_PASSWORD") {
          return Left(AuthInvalidUsernameOrPasswordDomainError());
        }
        return Left(UnauthorizedDomainError());
      }

      if (response.statusCode == 500) {
        return Left(InternalServerDataError());
      }

      return Left(UnknownDomainError());
    } catch (e) {
      return Left(UnknownDomainError());
    }
  }

  Future<Either<AppError, UserTokenModel>> refreshToken(
    String refreshToken,
  ) async {
    try {
      final response = await dio.get('/auth/tokens/refresh');

      final jsonBody = response.data;
      final responseCode = jsonBody['code'] as String;
      if (response.statusCode == 200) {
        if (responseCode == "TOKEN_REFRESHED") {
          return Right(UserTokenModel.fromJson(jsonBody));
        }
        return Left(AuthParsingError());
      }

      if (response.statusCode == 401) {
        return Left(UnauthorizedDomainError());
      }
      return Left(UnknownDomainError());
    } catch (e) {
      return Left(UnknownDomainError());
    }
  }
}
