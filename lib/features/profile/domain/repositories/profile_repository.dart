import 'package:fpdart/fpdart.dart';
import 'package:mini_mall_frontend/core/messages/errors/domain_error.dart';
import 'package:mini_mall_frontend/features/profile/domain/entities/profile.dart';

abstract class ProfileRepository {
  Future<Either<DomainError, Profile>> getProfileInformation();
}
