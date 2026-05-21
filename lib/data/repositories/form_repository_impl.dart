import '../../domain/entities/account_form.dart';
import '../../domain/entities/fatca_form.dart';
import '../../domain/entities/tax_form.dart';
import '../../domain/repositories/form_repository.dart';
import '../datasources/local_data_source.dart';
import '../datasources/remote_data_source.dart';

class FormRepositoryImpl implements FormRepository {
  final RemoteDataSource _remote;
  final LocalDataSource _local;

  FormRepositoryImpl(this._remote, this._local);

  // ── Defaults: fetch from API, fall back to local seed data ───────────────

  @override
  Future<AccountFormData> getAccountDefaults() =>
      _remote.getAccountDefaults().catchError((_) => _local.getAccountDefaults());

  @override
  Future<TaxFormData> getTaxDefaults() =>
      _remote.getTaxDefaults().catchError((_) => _local.getTaxDefaults());

  @override
  Future<FatcaW8FormData> getFatcaW8Defaults() =>
      _remote.getFatcaW8Defaults().catchError((_) => _local.getFatcaW8Defaults());

  @override
  Future<FatcaW9FormData> getFatcaW9Defaults() =>
      _remote.getFatcaW9Defaults().catchError((_) => _local.getFatcaW9Defaults());

  // ── Submit: POST to API ───────────────────────────────────────────────────

  @override
  Future<bool> submitForm(String formType, Map<String, dynamic> data) {
    return switch (formType) {
      'account' => _remote.submitAccount(data),
      'tax'     => _remote.submitTax(data),
      'fatca8'  => _remote.submitFatcaW8(data),
      'fatca9'  => _remote.submitFatcaW9(data),
      _         => Future.value(false),
    };
  }
}
