import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../providers/account_provider.dart';
import '../../providers/lookup_provider.dart';
import '../../widgets/dk_button.dart';
import '../../widgets/dk_field_card.dart';
import '../../widgets/dk_top_nav.dart';
import '../../widgets/dk_yes_no_toggle.dart';

class _FieldDef {
  final String key;
  final String label;
  final String type;
  final bool required;
  final List<String> options;
  final String? lookupType;
  final String? placeholder;
  final bool Function(Map<String, String>)? when;

  const _FieldDef({
    required this.key,
    required this.label,
    required this.type,
    this.required = false,
    this.options = const [],
    this.lookupType,
    this.placeholder,
    this.when,
  });
}

class AccountStepConfig {
  final String key;
  final String? sectionLabel;
  final List<_FieldDef> fields;
  const AccountStepConfig({required this.key, this.sectionLabel, required this.fields});
}

final List<AccountStepConfig> accStepConfigs = [
  AccountStepConfig(key: 'purpose', fields: [
    _FieldDef(key: 'purpose', label: 'Purpose of account', type: 'select', required: true,
        lookupType: 'PURPOSE',
        options: ['Salary', 'Investment', 'Savings', 'Other']),
    _FieldDef(key: 'describePurpose', label: 'Describe purpose', type: 'text', required: true,
        when: (v) => v['purpose'] == 'Other'),
  ]),
  AccountStepConfig(key: 'identity', fields: [
    _FieldDef(key: 'passportNo', label: 'Passport No', type: 'text', required: true),
    _FieldDef(key: 'passportIssue', label: 'Passport issue date', type: 'date', required: true),
    _FieldDef(key: 'passportExpiry', label: 'Passport expiry date', type: 'date', required: true),
    _FieldDef(key: 'countryIssuance', label: 'Country of Issuance', type: 'select', required: true,
        lookupType: 'COUNTRY',
        options: ['Qatar', 'UAE', 'Saudi Arabia', 'Kuwait', 'Bahrain', 'Oman', 'India', 'UK', 'USA', 'Egypt', 'Germany']),
    _FieldDef(key: 'placeBirth', label: 'Place of birth', type: 'select', required: true,
        lookupType: 'PLACE_BIRTH',
        options: ['Doha', 'Al Wakrah', 'Al Khor', 'Al Rayyan', 'Lusail', 'Other']),
    _FieldDef(key: 'dob', label: 'Date of birth', type: 'date', required: true),
    _FieldDef(key: 'nationality', label: 'Nationality', type: 'select', required: true,
        lookupType: 'COUNTRY',
        options: ['Qatar', 'UAE', 'Saudi Arabia', 'India', 'Egypt', 'Lebanon', 'UK', 'USA', 'Germany']),
    _FieldDef(key: 'gender', label: 'Gender', type: 'select', required: true,
        lookupType: 'GENDER',
        options: ['Male', 'Female']),
    _FieldDef(key: 'qidNo', label: 'QID No', type: 'text', required: true),
    _FieldDef(key: 'qidExpiry', label: 'QID expiry date', type: 'date', required: true),
    _FieldDef(key: 'socialStatus', label: 'Social status', type: 'select', required: true,
        lookupType: 'SOCIAL_STATUS',
        options: ['Single', 'Married', 'Divorced', 'Widowed']),
  ]),
  AccountStepConfig(key: 'fatca', fields: [
    _FieldDef(key: 'greenCard', label: 'Are you a green card holder?', type: 'yesno'),
    _FieldDef(key: 'usTaxId', label: 'US Tax ID No', type: 'text', required: true,
        when: (v) => v['greenCard'] == 'Yes'),
    _FieldDef(key: 'dualNationality', label: 'Do you have a dual nationality?', type: 'yesno'),
    _FieldDef(key: 'dualCountry', label: 'Country of dual nationality', type: 'select', required: true,
        lookupType: 'COUNTRY',
        options: ['UAE', 'Saudi Arabia', 'India', 'Egypt', 'Lebanon', 'UK', 'USA', 'Germany', 'Canada'],
        when: (v) => v['dualNationality'] == 'Yes'),
  ]),
  AccountStepConfig(key: 'qatarAddress', fields: [
    _FieldDef(key: 'homeAddress', label: 'Home address in Qatar', type: 'select', required: true,
        lookupType: 'HOME_TYPE',
        options: ['Owned', 'Rented', 'Family-owned', 'Company provided']),
    _FieldDef(key: 'buildingNo', label: 'Building No / Flat /Villa No', type: 'text', required: true),
    _FieldDef(key: 'zoneNo', label: 'Zone No', type: 'select', required: true,
        lookupType: 'ZONE',
        options: ['33', '38', '63', '67', '85', 'Other']),
    _FieldDef(key: 'city', label: 'City', type: 'select', required: true,
        lookupType: 'CITY_QAT',
        options: ['Doha', 'Al Wakrah', 'Al Khor', 'Al Rayyan', 'Lusail', 'Al Daayen', 'Umm Salal']),
    _FieldDef(key: 'streetNo', label: 'Street No', type: 'text', required: true),
    _FieldDef(key: 'mobile', label: 'Mobile No', type: 'text', required: true, placeholder: '000 000 00 00'),
    _FieldDef(key: 'email', label: 'Email address', type: 'email', required: true),
  ]),
  AccountStepConfig(key: 'hcAddress', fields: [
    _FieldDef(key: 'hcCountry', label: 'Country', type: 'select', required: true,
        lookupType: 'COUNTRY',
        options: ['Qatar', 'UAE', 'Saudi Arabia', 'India', 'Egypt', 'Lebanon', 'UK', 'USA', 'Germany', 'Canada']),
    _FieldDef(key: 'hcBuilding', label: 'Building name / House No', type: 'text', required: true),
    _FieldDef(key: 'hcStreet', label: 'Street Name / Street No', type: 'text', required: true),
    _FieldDef(key: 'hcTown', label: 'Town/Residential area', type: 'text', required: true),
    _FieldDef(key: 'hcCity', label: 'City', type: 'select', required: true,
        lookupType: 'HC_CITY',
        options: ['Berlin', 'Munich', 'Hamburg', 'Frankfurt', 'Cologne', 'Stuttgart', 'Other']),
    _FieldDef(key: 'hcPoBox', label: 'P.O Box', type: 'text'),
    _FieldDef(key: 'hcPhone', label: 'Home country phone No', type: 'text', required: true),
  ]),
  AccountStepConfig(key: 'nextOfKin', fields: [
    _FieldDef(key: 'kinName', label: 'Full name', type: 'text', required: true),
    _FieldDef(key: 'kinMobile', label: 'Mobile No', type: 'text', required: true, placeholder: '000 000 00 00'),
  ]),
  AccountStepConfig(key: 'financial', fields: [
    _FieldDef(key: 'sourceOfFunds', label: 'Source of funds', type: 'select', required: true,
        lookupType: 'SOURCE_OF_FUNDS',
        options: ['Salaried', 'Self-employed', 'Business income', 'Investments', 'Pension', 'Inheritance']),
    _FieldDef(key: 'monthlyIncome', label: 'Monthly income', type: 'amount', required: true),
    _FieldDef(key: 'otherAllowances', label: 'Other allowances', type: 'amount', required: true),
    _FieldDef(key: 'totalMonthlySalary', label: 'Total monthly salary (Net)', type: 'amount', required: true),
    _FieldDef(key: 'monthlyExpense', label: 'Monthly expense', type: 'amount', required: true),
    _FieldDef(key: 'basicSocialSalary', label: 'Basic & social salary', type: 'amount', required: true),
    _FieldDef(key: 'otherIncome', label: 'Other income amount', type: 'amount', required: true),
    _FieldDef(key: 'annualIncome', label: 'Annual income', type: 'amount', required: true),
    _FieldDef(key: 'annualExpense', label: 'Annual expense', type: 'amount', required: true),
  ]),
  AccountStepConfig(key: 'employment', fields: [
    _FieldDef(key: 'sector', label: 'Sector', type: 'segment', options: ['Private', 'Government']),
    _FieldDef(key: 'companyName', label: 'Company name', type: 'text', required: true),
    _FieldDef(key: 'empMobile', label: 'Business phone No', type: 'text', required: true, placeholder: '000 000 00 00'),
    _FieldDef(key: 'empAddress', label: 'Address', type: 'text', required: true),
    _FieldDef(key: 'joiningDate', label: 'Joining date', type: 'date', required: true),
    _FieldDef(key: 'empPoBox', label: 'P.O Box', type: 'text', required: true),
  ]),
  AccountStepConfig(key: 'relations', fields: [
    _FieldDef(key: 'relativeInDukhan', label: 'Do you have a relative employed in Dukhan bank?', type: 'yesno'),
    _FieldDef(key: 'relativeName', label: 'Full name', type: 'text', required: true,
        when: (v) => v['relativeInDukhan'] == 'Yes'),
    _FieldDef(key: 'relativeMobile', label: 'Mobile No', type: 'text', required: true, placeholder: '000 000 00 00',
        when: (v) => v['relativeInDukhan'] == 'Yes'),
    _FieldDef(key: 'relationOtherBanks', label: 'Do you have relationship with other banks?', type: 'yesno'),
    _FieldDef(key: 'otherBankName', label: 'Bank Name', type: 'select', required: true,
        lookupType: 'BANK',
        options: ['QNB', 'Commercial Bank', 'Doha Bank', 'HSBC', 'Mashreq', 'Standard Chartered', 'Other'],
        when: (v) => v['relationOtherBanks'] == 'Yes'),
  ]),
];

class AccountStepScreen extends ConsumerWidget {
  final int stepIndex;
  final VoidCallback onBack;
  final VoidCallback onClose;
  final VoidCallback onNext;

  const AccountStepScreen({
    super.key,
    required this.stepIndex,
    required this.onBack,
    required this.onClose,
    required this.onNext,
  });

  Map<String, String> _formMap(dynamic data) => {
        'purpose': data.purpose,
        'describePurpose': data.describePurpose,
        'passportNo': data.passportNo,
        'passportIssue': data.passportIssue,
        'passportExpiry': data.passportExpiry,
        'countryIssuance': data.countryIssuance,
        'placeBirth': data.placeBirth,
        'dob': data.dob,
        'nationality': data.nationality,
        'gender': data.gender,
        'qidNo': data.qidNo,
        'qidExpiry': data.qidExpiry,
        'socialStatus': data.socialStatus,
        'greenCard': data.greenCard,
        'usTaxId': data.usTaxId,
        'dualNationality': data.dualNationality,
        'dualCountry': data.dualCountry,
        'homeAddress': data.homeAddress,
        'buildingNo': data.buildingNo,
        'zoneNo': data.zoneNo,
        'city': data.city,
        'streetNo': data.streetNo,
        'mobile': data.mobile,
        'email': data.email,
        'hcCountry': data.hcCountry,
        'hcBuilding': data.hcBuilding,
        'hcStreet': data.hcStreet,
        'hcTown': data.hcTown,
        'hcCity': data.hcCity,
        'hcPoBox': data.hcPoBox,
        'hcPhone': data.hcPhone,
        'kinName': data.kinName,
        'kinMobile': data.kinMobile,
        'sourceOfFunds': data.sourceOfFunds,
        'monthlyIncome': data.monthlyIncome,
        'otherAllowances': data.otherAllowances,
        'totalMonthlySalary': data.totalMonthlySalary,
        'monthlyExpense': data.monthlyExpense,
        'basicSocialSalary': data.basicSocialSalary,
        'otherIncome': data.otherIncome,
        'annualIncome': data.annualIncome,
        'annualExpense': data.annualExpense,
        'relativeInDukhan': data.relativeInDukhan,
        'relativeName': data.relativeName,
        'relativeMobile': data.relativeMobile,
        'relationOtherBanks': data.relationOtherBanks,
        'otherBankName': data.otherBankName,
        'sector': data.sector,
        'companyName': data.companyName,
        'empMobile': data.empMobile,
        'empAddress': data.empAddress,
        'joiningDate': data.joiningDate,
        'empPoBox': data.empPoBox,
      };

  List<String> _options(WidgetRef ref, _FieldDef field) {
    if (field.lookupType == null) return field.options;
    return ref.watch(lookupProvider(field.lookupType!)).valueOrNull ?? field.options;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formData = ref.watch(accountNotifierProvider);
    final notifier = ref.read(accountNotifierProvider.notifier);
    final cfg = accStepConfigs[stepIndex];
    final values = _formMap(formData);
    final visible = cfg.fields.where((f) => f.when == null || f.when!(values)).toList();
    final valid = visible.every((f) => !f.required || (values[f.key]?.isNotEmpty ?? false));

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          DkTopNav(
            title: AppStrings.accountUpdate,
            onBack: onBack,
            onClose: onClose,
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 12),
              children: [
                for (final field in visible) ...[
                  _buildField(context, ref, field, values, notifier),
                  const SizedBox(height: 12),
                ],
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 10, 18, 14),
            child: DkButton(
              label: AppStrings.next,
              disabled: !valid,
              onPressed: valid ? onNext : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildField(BuildContext context, WidgetRef ref, _FieldDef field,
      Map<String, String> values, AccountNotifier notifier) {
    final val = values[field.key] ?? '';
    switch (field.type) {
      case 'yesno':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 2, bottom: 10),
              child: Text(field.label,
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.ink)),
            ),
            DkYesNoToggle(value: val, onChange: (v) => notifier.update(field.key, v)),
          ],
        );
      case 'segment':
        return DkSegmentControl(
          options: field.options,
          value: val,
          onChange: (v) => notifier.update(field.key, v),
        );
      case 'select':
        return DkSelectFieldCard(
          label: field.label,
          required: field.required,
          value: val,
          options: _options(ref, field),
          onChange: (v) => notifier.update(field.key, v),
        );
      case 'date':
        return DkDateFieldCard(
          label: field.label,
          required: field.required,
          value: val,
          onChange: (v) => notifier.update(field.key, v),
        );
      case 'amount':
        return DkTextFieldCard(
          label: field.label,
          required: field.required,
          value: val,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChange: (v) => notifier.update(field.key, v),
          trailing: const Text('QAR',
              style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.subtle)),
        );
      default:
        return DkTextFieldCard(
          label: field.label,
          required: field.required,
          value: val,
          placeholder: field.placeholder,
          keyboardType: field.type == 'email'
              ? TextInputType.emailAddress
              : TextInputType.text,
          onChange: (v) => notifier.update(field.key, v),
        );
    }
  }
}
