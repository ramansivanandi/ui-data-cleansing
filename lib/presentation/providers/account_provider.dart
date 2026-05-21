import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/local_data_source.dart';
import '../../data/datasources/remote_data_source.dart';
import '../../data/repositories/form_repository_impl.dart';
import '../../domain/entities/account_form.dart';
import '../../domain/usecases/submit_form_usecase.dart';

final _localSource = LocalDataSource();

final remoteDataSourceProvider = Provider((_) => RemoteDataSource());

final _formRepoProvider = Provider(
  (ref) => FormRepositoryImpl(ref.read(remoteDataSourceProvider), _localSource),
);

final submitFormUseCaseProvider = Provider(
  (ref) => SubmitFormUseCase(ref.read(_formRepoProvider)),
);

class AccountNotifier extends StateNotifier<AccountFormData> {
  final FormRepositoryImpl _repo;

  AccountNotifier(AccountFormData localDefaults, this._repo)
      : super(localDefaults) {
    _loadFromRemote();
  }

  Future<void> _loadFromRemote() async {
    try {
      final remote = await _repo.getAccountDefaults();
      if (mounted) state = remote;
    } catch (_) {
      // keep local seed data on error
    }
  }

  void update(String key, String value) {
    state = switch (key) {
      'purpose' => state.copyWith(purpose: value),
      'describePurpose' => state.copyWith(describePurpose: value),
      'passportNo' => state.copyWith(passportNo: value),
      'passportIssue' => state.copyWith(passportIssue: value),
      'passportExpiry' => state.copyWith(passportExpiry: value),
      'countryIssuance' => state.copyWith(countryIssuance: value),
      'placeBirth' => state.copyWith(placeBirth: value),
      'dob' => state.copyWith(dob: value),
      'nationality' => state.copyWith(nationality: value),
      'gender' => state.copyWith(gender: value),
      'qidNo' => state.copyWith(qidNo: value),
      'qidExpiry' => state.copyWith(qidExpiry: value),
      'socialStatus' => state.copyWith(socialStatus: value),
      'greenCard' => state.copyWith(greenCard: value),
      'usTaxId' => state.copyWith(usTaxId: value),
      'dualNationality' => state.copyWith(dualNationality: value),
      'dualCountry' => state.copyWith(dualCountry: value),
      'homeAddress' => state.copyWith(homeAddress: value),
      'buildingNo' => state.copyWith(buildingNo: value),
      'zoneNo' => state.copyWith(zoneNo: value),
      'townArea' => state.copyWith(townArea: value),
      'city' => state.copyWith(city: value),
      'streetNo' => state.copyWith(streetNo: value),
      'mobile' => state.copyWith(mobile: value),
      'email' => state.copyWith(email: value),
      'hcCountry' => state.copyWith(hcCountry: value),
      'hcUnit' => state.copyWith(hcUnit: value),
      'hcBuilding' => state.copyWith(hcBuilding: value),
      'hcStreet' => state.copyWith(hcStreet: value),
      'hcTown' => state.copyWith(hcTown: value),
      'hcCity' => state.copyWith(hcCity: value),
      'hcPoBox' => state.copyWith(hcPoBox: value),
      'hcPhone' => state.copyWith(hcPhone: value),
      'kinName' => state.copyWith(kinName: value),
      'kinMobile' => state.copyWith(kinMobile: value),
      'sourceOfFunds' => state.copyWith(sourceOfFunds: value),
      'monthlyIncome' => state.copyWith(monthlyIncome: value),
      'otherAllowances' => state.copyWith(otherAllowances: value),
      'totalMonthlySalary' => state.copyWith(totalMonthlySalary: value),
      'monthlyExpense' => state.copyWith(monthlyExpense: value),
      'basicSocialSalary' => state.copyWith(basicSocialSalary: value),
      'otherIncome' => state.copyWith(otherIncome: value),
      'annualIncome' => state.copyWith(annualIncome: value),
      'annualExpense' => state.copyWith(annualExpense: value),
      'relativeInDukhan' => state.copyWith(relativeInDukhan: value),
      'relativeName' => state.copyWith(relativeName: value),
      'relativeMobile' => state.copyWith(relativeMobile: value),
      'relationOtherBanks' => state.copyWith(relationOtherBanks: value),
      'otherBankName' => state.copyWith(otherBankName: value),
      'sector' => state.copyWith(sector: value),
      'companyName' => state.copyWith(companyName: value),
      'empMobile' => state.copyWith(empMobile: value),
      'empAddress' => state.copyWith(empAddress: value),
      'joiningDate' => state.copyWith(joiningDate: value),
      'empPoBox' => state.copyWith(empPoBox: value),
      _ => state,
    };
  }
}

final accountNotifierProvider =
    StateNotifierProvider<AccountNotifier, AccountFormData>((ref) {
  final repo = ref.read(_formRepoProvider);
  return AccountNotifier(_localSource.getAccountDefaults(), repo);
});
