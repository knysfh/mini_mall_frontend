import 'package:fpdart/fpdart.dart';
import 'package:logger/web.dart';
import 'package:mini_mall_frontend/core/messages/errors/domain_error.dart';
import 'package:mini_mall_frontend/features/profile/domain/entities/profile.dart';
import 'package:mini_mall_frontend/features/profile/domain/repositories/profile_repository.dart';
import 'package:mini_mall_frontend/features/profile/sources/remote_data_sources.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;
  final logger = Logger();

  ProfileRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<DomainError, Profile>> getProfileInformation() async {
    try {
      final profileModel = await remoteDataSource.getProfileInformation();
      return Right(
        Profile(locale: profileModel.locale, theme: profileModel.theme),
      );
    } catch (e) {
      logger.e('Data error occurred: ${e.toString()}');
      return Left(UnknownDomainError());
    }
  }
}
