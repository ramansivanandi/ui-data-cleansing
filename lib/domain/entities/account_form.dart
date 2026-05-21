class AccountFormData {
  final String purpose;
  final String describePurpose;
  final String passportNo;
  final String passportIssue;
  final String passportExpiry;
  final String countryIssuance;
  final String placeBirth;
  final String dob;
  final String nationality;
  final String gender;
  final String qidNo;
  final String qidExpiry;
  final String socialStatus;
  final String greenCard;
  final String usTaxId;
  final String dualNationality;
  final String dualCountry;
  final String homeAddress;
  final String buildingNo;
  final String zoneNo;
  final String townArea;
  final String city;
  final String streetNo;
  final String mobile;
  final String email;
  final String hcCountry;
  final String hcUnit;
  final String hcBuilding;
  final String hcStreet;
  final String hcTown;
  final String hcCity;
  final String hcPoBox;
  final String hcPhone;
  final String kinName;
  final String kinMobile;
  final String sourceOfFunds;
  final String monthlyIncome;
  final String otherAllowances;
  final String totalMonthlySalary;
  final String monthlyExpense;
  final String basicSocialSalary;
  final String otherIncome;
  final String annualIncome;
  final String annualExpense;
  final String relativeInDukhan;
  final String relativeName;
  final String relativeMobile;
  final String relationOtherBanks;
  final String otherBankName;
  final String sector;
  final String companyName;
  final String empMobile;
  final String empAddress;
  final String joiningDate;
  final String empPoBox;

  const AccountFormData({
    required this.purpose,
    required this.describePurpose,
    required this.passportNo,
    required this.passportIssue,
    required this.passportExpiry,
    required this.countryIssuance,
    required this.placeBirth,
    required this.dob,
    required this.nationality,
    required this.gender,
    required this.qidNo,
    required this.qidExpiry,
    required this.socialStatus,
    required this.greenCard,
    required this.usTaxId,
    required this.dualNationality,
    required this.dualCountry,
    required this.homeAddress,
    required this.buildingNo,
    required this.zoneNo,
    required this.townArea,
    required this.city,
    required this.streetNo,
    required this.mobile,
    required this.email,
    required this.hcCountry,
    required this.hcUnit,
    required this.hcBuilding,
    required this.hcStreet,
    required this.hcTown,
    required this.hcCity,
    required this.hcPoBox,
    required this.hcPhone,
    required this.kinName,
    required this.kinMobile,
    required this.sourceOfFunds,
    required this.monthlyIncome,
    required this.otherAllowances,
    required this.totalMonthlySalary,
    required this.monthlyExpense,
    required this.basicSocialSalary,
    required this.otherIncome,
    required this.annualIncome,
    required this.annualExpense,
    required this.relativeInDukhan,
    required this.relativeName,
    required this.relativeMobile,
    required this.relationOtherBanks,
    required this.otherBankName,
    required this.sector,
    required this.companyName,
    required this.empMobile,
    required this.empAddress,
    required this.joiningDate,
    required this.empPoBox,
  });

  AccountFormData copyWith({
    String? purpose, String? describePurpose, String? passportNo,
    String? passportIssue, String? passportExpiry, String? countryIssuance,
    String? placeBirth, String? dob, String? nationality, String? gender,
    String? qidNo, String? qidExpiry, String? socialStatus, String? greenCard,
    String? usTaxId, String? dualNationality, String? dualCountry,
    String? homeAddress, String? buildingNo, String? zoneNo, String? townArea,
    String? city, String? streetNo, String? mobile, String? email,
    String? hcCountry, String? hcUnit, String? hcBuilding, String? hcStreet,
    String? hcTown, String? hcCity, String? hcPoBox, String? hcPhone,
    String? kinName, String? kinMobile, String? sourceOfFunds,
    String? monthlyIncome, String? otherAllowances, String? totalMonthlySalary,
    String? monthlyExpense, String? basicSocialSalary, String? otherIncome,
    String? annualIncome, String? annualExpense, String? relativeInDukhan,
    String? relativeName, String? relativeMobile, String? relationOtherBanks,
    String? otherBankName, String? sector, String? companyName,
    String? empMobile, String? empAddress, String? joiningDate, String? empPoBox,
  }) => AccountFormData(
    purpose: purpose ?? this.purpose,
    describePurpose: describePurpose ?? this.describePurpose,
    passportNo: passportNo ?? this.passportNo,
    passportIssue: passportIssue ?? this.passportIssue,
    passportExpiry: passportExpiry ?? this.passportExpiry,
    countryIssuance: countryIssuance ?? this.countryIssuance,
    placeBirth: placeBirth ?? this.placeBirth,
    dob: dob ?? this.dob,
    nationality: nationality ?? this.nationality,
    gender: gender ?? this.gender,
    qidNo: qidNo ?? this.qidNo,
    qidExpiry: qidExpiry ?? this.qidExpiry,
    socialStatus: socialStatus ?? this.socialStatus,
    greenCard: greenCard ?? this.greenCard,
    usTaxId: usTaxId ?? this.usTaxId,
    dualNationality: dualNationality ?? this.dualNationality,
    dualCountry: dualCountry ?? this.dualCountry,
    homeAddress: homeAddress ?? this.homeAddress,
    buildingNo: buildingNo ?? this.buildingNo,
    zoneNo: zoneNo ?? this.zoneNo,
    townArea: townArea ?? this.townArea,
    city: city ?? this.city,
    streetNo: streetNo ?? this.streetNo,
    mobile: mobile ?? this.mobile,
    email: email ?? this.email,
    hcCountry: hcCountry ?? this.hcCountry,
    hcUnit: hcUnit ?? this.hcUnit,
    hcBuilding: hcBuilding ?? this.hcBuilding,
    hcStreet: hcStreet ?? this.hcStreet,
    hcTown: hcTown ?? this.hcTown,
    hcCity: hcCity ?? this.hcCity,
    hcPoBox: hcPoBox ?? this.hcPoBox,
    hcPhone: hcPhone ?? this.hcPhone,
    kinName: kinName ?? this.kinName,
    kinMobile: kinMobile ?? this.kinMobile,
    sourceOfFunds: sourceOfFunds ?? this.sourceOfFunds,
    monthlyIncome: monthlyIncome ?? this.monthlyIncome,
    otherAllowances: otherAllowances ?? this.otherAllowances,
    totalMonthlySalary: totalMonthlySalary ?? this.totalMonthlySalary,
    monthlyExpense: monthlyExpense ?? this.monthlyExpense,
    basicSocialSalary: basicSocialSalary ?? this.basicSocialSalary,
    otherIncome: otherIncome ?? this.otherIncome,
    annualIncome: annualIncome ?? this.annualIncome,
    annualExpense: annualExpense ?? this.annualExpense,
    relativeInDukhan: relativeInDukhan ?? this.relativeInDukhan,
    relativeName: relativeName ?? this.relativeName,
    relativeMobile: relativeMobile ?? this.relativeMobile,
    relationOtherBanks: relationOtherBanks ?? this.relationOtherBanks,
    otherBankName: otherBankName ?? this.otherBankName,
    sector: sector ?? this.sector,
    companyName: companyName ?? this.companyName,
    empMobile: empMobile ?? this.empMobile,
    empAddress: empAddress ?? this.empAddress,
    joiningDate: joiningDate ?? this.joiningDate,
    empPoBox: empPoBox ?? this.empPoBox,
  );

  Map<String, dynamic> toMap() => {
    'purpose': purpose, 'describePurpose': describePurpose,
    'passportNo': passportNo, 'passportIssue': passportIssue,
    'passportExpiry': passportExpiry, 'countryIssuance': countryIssuance,
    'placeBirth': placeBirth, 'dob': dob, 'nationality': nationality,
    'gender': gender, 'qidNo': qidNo, 'qidExpiry': qidExpiry,
    'socialStatus': socialStatus, 'greenCard': greenCard, 'usTaxId': usTaxId,
    'dualNationality': dualNationality, 'dualCountry': dualCountry,
    'homeAddress': homeAddress, 'buildingNo': buildingNo, 'zoneNo': zoneNo,
    'townArea': townArea, 'city': city, 'streetNo': streetNo,
    'mobile': mobile, 'email': email, 'hcCountry': hcCountry,
    'hcUnit': hcUnit, 'hcBuilding': hcBuilding, 'hcStreet': hcStreet,
    'hcTown': hcTown, 'hcCity': hcCity, 'hcPoBox': hcPoBox, 'hcPhone': hcPhone,
    'kinName': kinName, 'kinMobile': kinMobile, 'sourceOfFunds': sourceOfFunds,
    'monthlyIncome': monthlyIncome, 'otherAllowances': otherAllowances,
    'totalMonthlySalary': totalMonthlySalary, 'monthlyExpense': monthlyExpense,
    'basicSocialSalary': basicSocialSalary, 'otherIncome': otherIncome,
    'annualIncome': annualIncome, 'annualExpense': annualExpense,
    'relativeInDukhan': relativeInDukhan, 'relativeName': relativeName,
    'relativeMobile': relativeMobile, 'relationOtherBanks': relationOtherBanks,
    'otherBankName': otherBankName, 'sector': sector, 'companyName': companyName,
    'empMobile': empMobile, 'empAddress': empAddress,
    'joiningDate': joiningDate, 'empPoBox': empPoBox,
  };
}
