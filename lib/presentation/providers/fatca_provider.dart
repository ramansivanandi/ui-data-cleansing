import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/local_data_source.dart';
import '../../data/datasources/remote_data_source.dart';
import '../../data/repositories/form_repository_impl.dart';
import '../../domain/entities/fatca_form.dart';

final _local = LocalDataSource();

// ── FATCA W8 ─────────────────────────────────────────────────────────────────

class FatcaW8Notifier extends StateNotifier<FatcaW8FormData> {
  final FormRepositoryImpl _repo;

  FatcaW8Notifier(FatcaW8FormData localDefaults, this._repo)
      : super(localDefaults) {
    _loadFromRemote();
  }

  Future<void> _loadFromRemote() async {
    try {
      final remote = await _repo.getFatcaW8Defaults();
      if (mounted) state = remote;
    } catch (_) {}
  }

  void update(String key, String value) {
    state = switch (key) {
      'fullName' => state.copyWith(fullName: value),
      'dob' => state.copyWith(dob: value),
      'countryCitizenship' => state.copyWith(countryCitizenship: value),
      'address' => state.copyWith(address: value),
      'townCity' => state.copyWith(townCity: value),
      'country' => state.copyWith(country: value),
      'diffMailing' => state.copyWith(diffMailing: value),
      'mailAddress' => state.copyWith(mailAddress: value),
      'mailTownCity' => state.copyWith(mailTownCity: value),
      'usTin' => state.copyWith(usTin: value),
      'foreignTinRequired' => state.copyWith(foreignTinRequired: value),
      'foreignTin' => state.copyWith(foreignTin: value),
      'referenceNo' => state.copyWith(referenceNo: value),
      'beneficialResidence' => state.copyWith(beneficialResidence: value),
      'specialRates' => state.copyWith(specialRates: value),
      'withholdingRate' => state.copyWith(withholdingRate: value),
      'incomeType' => state.copyWith(incomeType: value),
      'treatyReasons' => state.copyWith(treatyReasons: value),
      _ => state,
    };
  }
}

final fatcaW8NotifierProvider =
    StateNotifierProvider<FatcaW8Notifier, FatcaW8FormData>(
  (ref) => FatcaW8Notifier(
    _local.getFatcaW8Defaults(),
    FormRepositoryImpl(RemoteDataSource(), _local),
  ),
);

// ── FATCA W9 ─────────────────────────────────────────────────────────────────

class FatcaW9Notifier extends StateNotifier<FatcaW9FormData> {
  final FormRepositoryImpl _repo;

  FatcaW9Notifier(FatcaW9FormData localDefaults, this._repo)
      : super(localDefaults) {
    _loadFromRemote();
  }

  Future<void> _loadFromRemote() async {
    try {
      final remote = await _repo.getFatcaW9Defaults();
      if (mounted) state = remote;
    } catch (_) {}
  }

  void update(String key, String value) {
    state = switch (key) {
      'fullName' => state.copyWith(fullName: value),
      'businessName' => state.copyWith(businessName: value),
      'federalTaxClass' => state.copyWith(federalTaxClass: value),
      'llcSubtype' => state.copyWith(llcSubtype: value),
      'foreignBeneficiaries' => state.copyWith(foreignBeneficiaries: value),
      'exemptPayeeCode' => state.copyWith(exemptPayeeCode: value),
      'exemptFatcaCode' => state.copyWith(exemptFatcaCode: value),
      'requesterNameAddress' => state.copyWith(requesterNameAddress: value),
      'address' => state.copyWith(address: value),
      'townCity' => state.copyWith(townCity: value),
      'accountNumber' => state.copyWith(accountNumber: value),
      'ssn' => state.copyWith(ssn: value),
      'ein' => state.copyWith(ein: value),
      _ => state,
    };
  }
}

final fatcaW9NotifierProvider =
    StateNotifierProvider<FatcaW9Notifier, FatcaW9FormData>(
  (ref) => FatcaW9Notifier(
    _local.getFatcaW9Defaults(),
    FormRepositoryImpl(RemoteDataSource(), _local),
  ),
);
