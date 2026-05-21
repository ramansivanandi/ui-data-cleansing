import '../entities/account_form.dart';
import '../entities/tax_form.dart';
import '../entities/fatca_form.dart';

abstract interface class FormRepository {
  Future<AccountFormData> getAccountDefaults();
  Future<TaxFormData> getTaxDefaults();
  Future<FatcaW8FormData> getFatcaW8Defaults();
  Future<FatcaW9FormData> getFatcaW9Defaults();
  Future<bool> submitForm(String formType, Map<String, dynamic> data);
}
