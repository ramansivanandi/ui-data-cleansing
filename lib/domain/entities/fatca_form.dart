class FatcaW8FormData {
  final String fullName;
  final String dob;
  final String countryCitizenship;
  final String address;
  final String townCity;
  final String country;
  final String diffMailing;
  final String mailAddress;
  final String mailTownCity;
  final String usTin;
  final String foreignTinRequired;
  final String foreignTin;
  final String referenceNo;
  final String beneficialResidence;
  final String specialRates;
  final String withholdingRate;
  final String incomeType;
  final String treatyReasons;

  const FatcaW8FormData({
    required this.fullName,
    required this.dob,
    required this.countryCitizenship,
    required this.address,
    required this.townCity,
    required this.country,
    required this.diffMailing,
    required this.mailAddress,
    required this.mailTownCity,
    required this.usTin,
    required this.foreignTinRequired,
    required this.foreignTin,
    required this.referenceNo,
    required this.beneficialResidence,
    required this.specialRates,
    required this.withholdingRate,
    required this.incomeType,
    required this.treatyReasons,
  });

  FatcaW8FormData copyWith({
    String? fullName, String? dob, String? countryCitizenship, String? address,
    String? townCity, String? country, String? diffMailing, String? mailAddress,
    String? mailTownCity, String? usTin, String? foreignTinRequired,
    String? foreignTin, String? referenceNo, String? beneficialResidence,
    String? specialRates, String? withholdingRate, String? incomeType,
    String? treatyReasons,
  }) => FatcaW8FormData(
    fullName: fullName ?? this.fullName,
    dob: dob ?? this.dob,
    countryCitizenship: countryCitizenship ?? this.countryCitizenship,
    address: address ?? this.address,
    townCity: townCity ?? this.townCity,
    country: country ?? this.country,
    diffMailing: diffMailing ?? this.diffMailing,
    mailAddress: mailAddress ?? this.mailAddress,
    mailTownCity: mailTownCity ?? this.mailTownCity,
    usTin: usTin ?? this.usTin,
    foreignTinRequired: foreignTinRequired ?? this.foreignTinRequired,
    foreignTin: foreignTin ?? this.foreignTin,
    referenceNo: referenceNo ?? this.referenceNo,
    beneficialResidence: beneficialResidence ?? this.beneficialResidence,
    specialRates: specialRates ?? this.specialRates,
    withholdingRate: withholdingRate ?? this.withholdingRate,
    incomeType: incomeType ?? this.incomeType,
    treatyReasons: treatyReasons ?? this.treatyReasons,
  );

  Map<String, dynamic> toMap() => {
    'fullName': fullName, 'dob': dob, 'countryCitizenship': countryCitizenship,
    'address': address, 'townCity': townCity, 'country': country,
    'diffMailing': diffMailing, 'mailAddress': mailAddress,
    'mailTownCity': mailTownCity, 'usTin': usTin,
    'foreignTinRequired': foreignTinRequired, 'foreignTin': foreignTin,
    'referenceNo': referenceNo, 'beneficialResidence': beneficialResidence,
    'specialRates': specialRates, 'withholdingRate': withholdingRate,
    'incomeType': incomeType, 'treatyReasons': treatyReasons,
  };
}

class FatcaW9FormData {
  final String fullName;
  final String businessName;
  final String federalTaxClass;
  final String llcSubtype;
  final String foreignBeneficiaries;
  final String exemptPayeeCode;
  final String exemptFatcaCode;
  final String requesterNameAddress;
  final String address;
  final String townCity;
  final String accountNumber;
  final String ssn;
  final String ein;

  const FatcaW9FormData({
    required this.fullName,
    required this.businessName,
    required this.federalTaxClass,
    required this.llcSubtype,
    required this.foreignBeneficiaries,
    required this.exemptPayeeCode,
    required this.exemptFatcaCode,
    required this.requesterNameAddress,
    required this.address,
    required this.townCity,
    required this.accountNumber,
    required this.ssn,
    required this.ein,
  });

  FatcaW9FormData copyWith({
    String? fullName, String? businessName, String? federalTaxClass,
    String? llcSubtype, String? foreignBeneficiaries, String? exemptPayeeCode,
    String? exemptFatcaCode, String? requesterNameAddress, String? address,
    String? townCity, String? accountNumber, String? ssn, String? ein,
  }) => FatcaW9FormData(
    fullName: fullName ?? this.fullName,
    businessName: businessName ?? this.businessName,
    federalTaxClass: federalTaxClass ?? this.federalTaxClass,
    llcSubtype: llcSubtype ?? this.llcSubtype,
    foreignBeneficiaries: foreignBeneficiaries ?? this.foreignBeneficiaries,
    exemptPayeeCode: exemptPayeeCode ?? this.exemptPayeeCode,
    exemptFatcaCode: exemptFatcaCode ?? this.exemptFatcaCode,
    requesterNameAddress: requesterNameAddress ?? this.requesterNameAddress,
    address: address ?? this.address,
    townCity: townCity ?? this.townCity,
    accountNumber: accountNumber ?? this.accountNumber,
    ssn: ssn ?? this.ssn,
    ein: ein ?? this.ein,
  );

  Map<String, dynamic> toMap() => {
    'fullName': fullName, 'businessName': businessName,
    'federalTaxClass': federalTaxClass, 'llcSubtype': llcSubtype,
    'foreignBeneficiaries': foreignBeneficiaries, 'exemptPayeeCode': exemptPayeeCode,
    'exemptFatcaCode': exemptFatcaCode, 'requesterNameAddress': requesterNameAddress,
    'address': address, 'townCity': townCity, 'accountNumber': accountNumber,
    'ssn': ssn, 'ein': ein,
  };
}
