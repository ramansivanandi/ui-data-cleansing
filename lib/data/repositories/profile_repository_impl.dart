import '../../domain/entities/profile_section.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/local_data_source.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final LocalDataSource _dataSource;
  ProfileRepositoryImpl(this._dataSource);

  @override
  List<ProfileSection> getProfileSections() => _dataSource.getProfileSections();
}
