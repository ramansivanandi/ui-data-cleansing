import '../entities/profile_section.dart';
import '../repositories/profile_repository.dart';

class GetProfileSectionsUseCase {
  final ProfileRepository _repository;
  const GetProfileSectionsUseCase(this._repository);

  List<ProfileSection> call() => _repository.getProfileSections();
}
