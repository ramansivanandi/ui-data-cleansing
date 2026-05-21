import '../entities/profile_section.dart';

abstract interface class ProfileRepository {
  List<ProfileSection> getProfileSections();
}
