import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/local_data_source.dart';
import '../../data/datasources/remote_data_source.dart';
import '../../data/repositories/form_repository_impl.dart';
import '../../domain/entities/tax_form.dart';

final _local = LocalDataSource();

class TaxNotifier extends StateNotifier<TaxFormData> {
  final FormRepositoryImpl _repo;

  TaxNotifier(TaxFormData localDefaults, this._repo) : super(localDefaults) {
    _loadFromRemote();
  }

  Future<void> _loadFromRemote() async {
    try {
      final remote = await _repo.getTaxDefaults();
      if (mounted) state = remote;
    } catch (_) {}
  }

  void update(String key, String value) {
    state = switch (key) {
      'familyName' => state.copyWith(familyName: value),
      'title' => state.copyWith(title: value),
      'firstName' => state.copyWith(firstName: value),
      'middleName' => state.copyWith(middleName: value),
      'dob' => state.copyWith(dob: value),
      'countryOfBirth' => state.copyWith(countryOfBirth: value),
      'placeOfBirth' => state.copyWith(placeOfBirth: value),
      'address' => state.copyWith(address: value),
      'townCity' => state.copyWith(townCity: value),
      'country' => state.copyWith(country: value),
      'postalCode' => state.copyWith(postalCode: value),
      'diffMailing' => state.copyWith(diffMailing: value),
      'mailAddress' => state.copyWith(mailAddress: value),
      'mailAddress2' => state.copyWith(mailAddress2: value),
      'mailCountry' => state.copyWith(mailCountry: value),
      'mailPostal' => state.copyWith(mailPostal: value),
      'taxCountry' => state.copyWith(taxCountry: value),
      'tinAvailable' => state.copyWith(tinAvailable: value),
      'tin' => state.copyWith(tin: value),
      'reason' => state.copyWith(reason: value),
      'explanation' => state.copyWith(explanation: value),
      'tinDocName' => state.copyWith(tinDocName: value),
      _ => state,
    };
  }
}

final taxNotifierProvider = StateNotifierProvider<TaxNotifier, TaxFormData>(
  (ref) => TaxNotifier(
    _local.getTaxDefaults(),
    FormRepositoryImpl(RemoteDataSource(), _local),
  ),
);
