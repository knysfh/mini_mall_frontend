import 'package:fpdart/fpdart.dart';
import 'package:mini_mall_frontend/core/messages/errors/domain_error.dart';
import 'package:mini_mall_frontend/features/profile/domain/entities/profile.dart';
import 'package:mini_mall_frontend/features/profile/domain/repositories/profile_repository.dart';

class GetProfileUsecase {
  final ProfileRepository profileRepository;

  GetProfileUsecase(this.profileRepository);

  Future<Either<DomainError, Profile>> call() async {
    return await profileRepository.getProfileInformation();
  }
}
