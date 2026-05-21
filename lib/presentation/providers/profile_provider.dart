import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/local_data_source.dart';
import '../../data/repositories/profile_repository_impl.dart';
import '../../domain/entities/profile_section.dart';
import '../../domain/usecases/get_profile_sections_usecase.dart';

final _localDataSourceProvider = Provider((_) => LocalDataSource());

final _profileRepoProvider = Provider(
  (ref) => ProfileRepositoryImpl(ref.read(_localDataSourceProvider)),
);

final getProfileSectionsUseCaseProvider = Provider(
  (ref) => GetProfileSectionsUseCase(ref.read(_profileRepoProvider)),
);

class ProfileState {
  final List<ProfileSection> sections;
  final Map<String, String> statuses;

  const ProfileState({required this.sections, required this.statuses});

  ProfileState copyWith({
    List<ProfileSection>? sections,
    Map<String, String>? statuses,
  }) => ProfileState(
        sections: sections ?? this.sections,
        statuses: statuses ?? this.statuses,
      );
}

class ProfileNotifier extends StateNotifier<ProfileState> {
  ProfileNotifier(GetProfileSectionsUseCase useCase)
      : super(ProfileState(
          sections: useCase(),
          statuses: const {
            'qid': 'pending',
            'account': 'pending',
            'tax': 'pending',
            'fatca8': 'pending',
            'fatca9': 'pending',
          },
        ));

  void markDone(String key) {
    final updated = Map<String, String>.from(state.statuses)..[key] = 'done';
    state = state.copyWith(statuses: updated);
  }
}

final profileNotifierProvider =
    StateNotifierProvider<ProfileNotifier, ProfileState>(
  (ref) => ProfileNotifier(ref.read(getProfileSectionsUseCaseProvider)),
);
