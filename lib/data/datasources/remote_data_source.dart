import 'package:dio/dio.dart';
import '../../core/config/app_config.dart';
import '../../domain/entities/account_form.dart';
import '../../domain/entities/fatca_form.dart';
import '../../domain/entities/lookup_item.dart';
import '../../domain/entities/tax_form.dart';

class RemoteDataSource {
  final Dio _dio;

  RemoteDataSource({Dio? dio})
      : _dio = dio ??
            Dio(BaseOptions(
              baseUrl: AppConfig.apiV1,
              connectTimeout: const Duration(seconds: 10),
              receiveTimeout: const Duration(seconds: 15),
              headers: {'Content-Type': 'application/json'},
            ));

  final String _cid = AppConfig.defaultCustomerId;

  // ── Account ──────────────────────────────────────────────────────────────

  Future<AccountFormData> getAccountDefaults() async {
    final resp = await _dio.get('/customers/$_cid/account');
    final d = resp.data['data'] as Map<String, dynamic>;
    return _accountFromMap(d);
  }

  Future<bool> submitAccount(Map<String, dynamic> data) async {
    final resp = await _dio.put('/customers/$_cid/account', data: data);
    return resp.data['success'] == true;
  }

  // ── Tax ──────────────────────────────────────────────────────────────────

  Future<TaxFormData> getTaxDefaults() async {
    final resp = await _dio.get('/customers/$_cid/tax');
    final d = resp.data['data'] as Map<String, dynamic>;
    return _taxFromMap(d);
  }

  Future<bool> submitTax(Map<String, dynamic> data) async {
    final resp = await _dio.put('/customers/$_cid/tax', data: data);
    return resp.data['success'] == true;
  }

  // ── FATCA W8 ─────────────────────────────────────────────────────────────

  Future<FatcaW8FormData> getFatcaW8Defaults() async {
    final resp = await _dio.get('/customers/$_cid/fatca/w8');
    final d = resp.data['data'] as Map<String, dynamic>;
    return _w8FromMap(d);
  }

  Future<bool> submitFatcaW8(Map<String, dynamic> data) async {
    final resp = await _dio.put('/customers/$_cid/fatca/w8', data: data);
    return resp.data['success'] == true;
  }

  // ── FATCA W9 ─────────────────────────────────────────────────────────────

  Future<FatcaW9FormData> getFatcaW9Defaults() async {
    final resp = await _dio.get('/customers/$_cid/fatca/w9');
    final d = resp.data['data'] as Map<String, dynamic>;
    return _w9FromMap(d);
  }

  Future<bool> submitFatcaW9(Map<String, dynamic> data) async {
    final resp = await _dio.put('/customers/$_cid/fatca/w9', data: data);
    return resp.data['success'] == true;
  }

  // ── OTP ──────────────────────────────────────────────────────────────────

  Future<bool> sendOtp(String mobile) async {
    final resp = await _dio.post(
      '/otp/send',
      queryParameters: {'customerId': _cid, 'mobile': mobile},
    );
    return resp.data['success'] == true;
  }

  Future<bool> verifyOtp(String otp, String formKey) async {
    final resp = await _dio.post('/otp/verify', data: {
      'customerId': _cid,
      'otp': otp,
      'formKey': formKey,
    });
    return resp.data['success'] == true && resp.data['data'] == true;
  }

  // ── Lookup ───────────────────────────────────────────────────────────────

  Future<List<LookupItem>> fetchLookup(String type) async {
    final resp = await _dio.get('/lookup/$type');
    final items = resp.data['data'] as List<dynamic>;
    return items.map((e) => LookupItem.fromJson(e as Map<String, dynamic>)).toList();
  }

  // ── QID ──────────────────────────────────────────────────────────────────

  Future<bool> captureQid(String side, String imageRef) async {
    final resp = await _dio.post('/customers/$_cid/qid/capture',
        data: {'side': side, 'imageRef': imageRef});
    return resp.data['success'] == true;
  }

  Future<bool> verifyQid() async {
    final resp = await _dio.post('/customers/$_cid/qid/verify');
    return resp.data['success'] == true;
  }

  // ── Mappers ──────────────────────────────────────────────────────────────

  AccountFormData _accountFromMap(Map<String, dynamic> d) => AccountFormData(
        purpose: d['purpose'] ?? '',
        describePurpose: d['describePurpose'] ?? '',
        passportNo: d['passportNo'] ?? '',
        passportIssue: d['passportIssue'] ?? '',
        passportExpiry: d['passportExpiry'] ?? '',
        countryIssuance: d['countryIssuance'] ?? '',
        placeBirth: d['placeBirth'] ?? '',
        dob: d['dob'] ?? '',
        nationality: d['nationality'] ?? '',
        gender: d['gender'] ?? '',
        qidNo: d['qidNo'] ?? '',
        qidExpiry: d['qidExpiry'] ?? '',
        socialStatus: d['socialStatus'] ?? '',
        greenCard: d['greenCard'] ?? '',
        usTaxId: d['usTaxId'] ?? '',
        dualNationality: d['dualNationality'] ?? '',
        dualCountry: d['dualCountry'] ?? '',
        homeAddress: d['homeAddress'] ?? '',
        buildingNo: d['buildingNo'] ?? '',
        zoneNo: d['zoneNo'] ?? '',
        townArea: d['townArea'] ?? '',
        city: d['city'] ?? '',
        streetNo: d['streetNo'] ?? '',
        mobile: d['mobile'] ?? '',
        email: d['email'] ?? '',
        hcCountry: d['hcCountry'] ?? '',
        hcUnit: d['hcUnit'] ?? '',
        hcBuilding: d['hcBuilding'] ?? '',
        hcStreet: d['hcStreet'] ?? '',
        hcTown: d['hcTown'] ?? '',
        hcCity: d['hcCity'] ?? '',
        hcPoBox: d['hcPoBox'] ?? '',
        hcPhone: d['hcPhone'] ?? '',
        kinName: d['kinName'] ?? '',
        kinMobile: d['kinMobile'] ?? '',
        sourceOfFunds: d['sourceOfFunds'] ?? '',
        monthlyIncome: d['monthlyIncome'] ?? '',
        otherAllowances: d['otherAllowances'] ?? '',
        totalMonthlySalary: d['totalMonthlySalary'] ?? '',
        monthlyExpense: d['monthlyExpense'] ?? '',
        basicSocialSalary: d['basicSocialSalary'] ?? '',
        otherIncome: d['otherIncome'] ?? '',
        annualIncome: d['annualIncome'] ?? '',
        annualExpense: d['annualExpense'] ?? '',
        relativeInDukhan: d['relativeInDukhan'] ?? '',
        relativeName: d['relativeName'] ?? '',
        relativeMobile: d['relativeMobile'] ?? '',
        relationOtherBanks: d['relationOtherBanks'] ?? '',
        otherBankName: d['otherBankName'] ?? '',
        sector: d['sector'] ?? '',
        companyName: d['companyName'] ?? '',
        empMobile: d['empMobile'] ?? '',
        empAddress: d['empAddress'] ?? '',
        joiningDate: d['joiningDate'] ?? '',
        empPoBox: d['empPoBox'] ?? '',
      );

  TaxFormData _taxFromMap(Map<String, dynamic> d) => TaxFormData(
        familyName: d['familyName'] ?? '',
        title: d['title'] ?? '',
        firstName: d['firstName'] ?? '',
        middleName: d['middleName'] ?? '',
        dob: d['dob'] ?? '',
        countryOfBirth: d['countryOfBirth'] ?? '',
        placeOfBirth: d['placeOfBirth'] ?? '',
        address: d['address'] ?? '',
        townCity: d['townCity'] ?? '',
        country: d['country'] ?? '',
        postalCode: d['postalCode'] ?? '',
        diffMailing: d['diffMailing'] ?? '',
        mailAddress: d['mailAddress'] ?? '',
        mailAddress2: d['mailAddress2'] ?? '',
        mailCountry: d['mailCountry'] ?? '',
        mailPostal: d['mailPostal'] ?? '',
        taxCountry: d['taxCountry'] ?? '',
        tinAvailable: d['tinAvailable'] ?? '',
        tin: d['tin'] ?? '',
        reason: d['reason'] ?? '',
        explanation: d['explanation'] ?? '',
        tinDocName: d['tinDocName'],
      );

  FatcaW8FormData _w8FromMap(Map<String, dynamic> d) => FatcaW8FormData(
        fullName: d['fullName'] ?? '',
        dob: d['dob'] ?? '',
        countryCitizenship: d['countryCitizenship'] ?? '',
        address: d['address'] ?? '',
        townCity: d['townCity'] ?? '',
        country: d['country'] ?? '',
        diffMailing: d['diffMailing'] ?? '',
        mailAddress: d['mailAddress'] ?? '',
        mailTownCity: d['mailTownCity'] ?? '',
        usTin: d['usTin'] ?? '',
        foreignTinRequired: d['foreignTinRequired'] ?? '',
        foreignTin: d['foreignTin'] ?? '',
        referenceNo: d['referenceNo'] ?? '',
        beneficialResidence: d['beneficialResidence'] ?? '',
        specialRates: d['specialRates'] ?? '',
        withholdingRate: d['withholdingRate'] ?? '',
        incomeType: d['incomeType'] ?? '',
        treatyReasons: d['treatyReasons'] ?? '',
      );

  FatcaW9FormData _w9FromMap(Map<String, dynamic> d) => FatcaW9FormData(
        fullName: d['fullName'] ?? '',
        businessName: d['businessName'] ?? '',
        federalTaxClass: d['federalTaxClass'] ?? '',
        llcSubtype: d['llcSubtype'] ?? '',
        foreignBeneficiaries: d['foreignBeneficiaries'] ?? '',
        exemptPayeeCode: d['exemptPayeeCode'] ?? '',
        exemptFatcaCode: d['exemptFatcaCode'] ?? '',
        requesterNameAddress: d['requesterNameAddress'] ?? '',
        address: d['address'] ?? '',
        townCity: d['townCity'] ?? '',
        accountNumber: d['accountNumber'] ?? '',
        ssn: d['ssn'] ?? '',
        ein: d['ein'] ?? '',
      );
}
