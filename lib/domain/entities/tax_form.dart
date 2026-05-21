class TaxFormData {
  final String familyName;
  final String title;
  final String firstName;
  final String middleName;
  final String dob;
  final String countryOfBirth;
  final String placeOfBirth;
  final String address;
  final String townCity;
  final String country;
  final String postalCode;
  final String diffMailing;
  final String mailAddress;
  final String mailAddress2;
  final String mailCountry;
  final String mailPostal;
  final String taxCountry;
  final String tinAvailable;
  final String tin;
  final String reason;
  final String explanation;
  final String? tinDocName;

  const TaxFormData({
    required this.familyName,
    required this.title,
    required this.firstName,
    required this.middleName,
    required this.dob,
    required this.countryOfBirth,
    required this.placeOfBirth,
    required this.address,
    required this.townCity,
    required this.country,
    required this.postalCode,
    required this.diffMailing,
    required this.mailAddress,
    required this.mailAddress2,
    required this.mailCountry,
    required this.mailPostal,
    required this.taxCountry,
    required this.tinAvailable,
    required this.tin,
    required this.reason,
    required this.explanation,
    this.tinDocName,
  });

  TaxFormData copyWith({
    String? familyName, String? title, String? firstName, String? middleName,
    String? dob, String? countryOfBirth, String? placeOfBirth, String? address,
    String? townCity, String? country, String? postalCode, String? diffMailing,
    String? mailAddress, String? mailAddress2, String? mailCountry,
    String? mailPostal, String? taxCountry, String? tinAvailable, String? tin,
    String? reason, String? explanation, String? tinDocName,
  }) => TaxFormData(
    familyName: familyName ?? this.familyName,
    title: title ?? this.title,
    firstName: firstName ?? this.firstName,
    middleName: middleName ?? this.middleName,
    dob: dob ?? this.dob,
    countryOfBirth: countryOfBirth ?? this.countryOfBirth,
    placeOfBirth: placeOfBirth ?? this.placeOfBirth,
    address: address ?? this.address,
    townCity: townCity ?? this.townCity,
    country: country ?? this.country,
    postalCode: postalCode ?? this.postalCode,
    diffMailing: diffMailing ?? this.diffMailing,
    mailAddress: mailAddress ?? this.mailAddress,
    mailAddress2: mailAddress2 ?? this.mailAddress2,
    mailCountry: mailCountry ?? this.mailCountry,
    mailPostal: mailPostal ?? this.mailPostal,
    taxCountry: taxCountry ?? this.taxCountry,
    tinAvailable: tinAvailable ?? this.tinAvailable,
    tin: tin ?? this.tin,
    reason: reason ?? this.reason,
    explanation: explanation ?? this.explanation,
    tinDocName: tinDocName ?? this.tinDocName,
  );

  Map<String, dynamic> toMap() => {
    'familyName': familyName, 'title': title, 'firstName': firstName,
    'middleName': middleName, 'dob': dob, 'countryOfBirth': countryOfBirth,
    'placeOfBirth': placeOfBirth, 'address': address, 'townCity': townCity,
    'country': country, 'postalCode': postalCode, 'diffMailing': diffMailing,
    'mailAddress': mailAddress, 'mailAddress2': mailAddress2,
    'mailCountry': mailCountry, 'mailPostal': mailPostal,
    'taxCountry': taxCountry, 'tinAvailable': tinAvailable, 'tin': tin,
    'reason': reason, 'explanation': explanation,
    if (tinDocName != null) 'tinDocName': tinDocName,
  };
}
