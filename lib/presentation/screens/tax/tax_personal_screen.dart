import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../providers/lookup_provider.dart';
import '../../providers/tax_provider.dart';
import '../../widgets/dk_button.dart';
import '../../widgets/dk_field_card.dart';
import '../../widgets/dk_top_nav.dart';
import '../../widgets/dk_yes_no_toggle.dart';

class TaxPersonalScreen extends ConsumerWidget {
  final VoidCallback onBack;
  final VoidCallback onClose;
  final VoidCallback onNext;

  const TaxPersonalScreen({
    super.key,
    required this.onBack,
    required this.onClose,
    required this.onNext,
  });

  static const _countries = ['Qatar', 'UAE', 'Saudi Arabia', 'India', 'Egypt', 'Lebanon', 'UK', 'USA', 'Germany', 'Morocco'];
  static const _titles = ['Mr', 'Mrs', 'Ms', 'Miss', 'Dr', 'Sheikh'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final v = ref.watch(taxNotifierProvider);
    final n = ref.read(taxNotifierProvider.notifier);
    final countries = ref.watch(lookupProvider('COUNTRY')).valueOrNull ?? _countries;
    final titles = ref.watch(lookupProvider('TITLE')).valueOrNull ?? _titles;

    final reqOk = v.familyName.isNotEmpty && v.title.isNotEmpty &&
        v.firstName.isNotEmpty && v.dob.isNotEmpty &&
        v.countryOfBirth.isNotEmpty && v.address.isNotEmpty &&
        v.townCity.isNotEmpty && v.country.isNotEmpty;
    final mailOk = v.diffMailing != 'Yes' ||
        (v.mailAddress.isNotEmpty && v.mailAddress2.isNotEmpty && v.mailCountry.isNotEmpty);
    final valid = reqOk && mailOk;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          DkTopNav(title: AppStrings.selfTaxDeclaration, onBack: onBack, onClose: onClose),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 12),
              children: [
                _sectionLabel('Account holder information'),
                DkSelectFieldCard(label: 'Title', required: true, value: v.title,
                    options: titles, onChange: (val) => n.update('title', val)),
                const SizedBox(height: 12),
                DkTextFieldCard(label: 'Family name or surname', value: v.familyName,
                    onChange: (val) => n.update('familyName', val)),
                const SizedBox(height: 12),
                DkTextFieldCard(label: 'First or given name', value: v.firstName,
                    onChange: (val) => n.update('firstName', val)),
                const SizedBox(height: 12),
                DkTextFieldCard(label: 'Middle name', value: v.middleName,
                    onChange: (val) => n.update('middleName', val)),
                const SizedBox(height: 12),
                DkDateFieldCard(label: 'Date of birth', required: true, value: v.dob,
                    onChange: (val) => n.update('dob', val)),
                const SizedBox(height: 12),
                DkSelectFieldCard(label: 'Country of birth', required: true,
                    value: v.countryOfBirth, options: countries,
                    onChange: (val) => n.update('countryOfBirth', val)),
                const SizedBox(height: 12),
                DkTextFieldCard(label: 'Place of birth', value: v.placeOfBirth,
                    onChange: (val) => n.update('placeOfBirth', val)),
                const SizedBox(height: 14),
                _sectionLabel('Current residence address'),
                DkTextFieldCard(label: 'Address', required: true, value: v.address,
                    onChange: (val) => n.update('address', val)),
                const SizedBox(height: 4),
                Text('House / Apt / Suite Name, Number, Street, if any',
                    style: const TextStyle(fontSize: 11.5, color: AppColors.muted)),
                const SizedBox(height: 12),
                DkTextFieldCard(label: 'Town / City / Province / County / State',
                    required: true, value: v.townCity,
                    onChange: (val) => n.update('townCity', val)),
                const SizedBox(height: 12),
                DkSelectFieldCard(label: 'Country', required: true, value: v.country,
                    options: countries, onChange: (val) => n.update('country', val)),
                const SizedBox(height: 12),
                DkTextFieldCard(label: 'Postal Code/ZIP Code', value: v.postalCode,
                    onChange: (val) => n.update('postalCode', val)),
                const SizedBox(height: 18),
                Padding(
                  padding: const EdgeInsets.only(left: 2, bottom: 10),
                  child: Text('Do you have a different mailing address?',
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600,
                          color: AppColors.ink)),
                ),
                DkYesNoToggle(value: v.diffMailing, onChange: (val) => n.update('diffMailing', val)),
                if (v.diffMailing == 'Yes') ...[
                  const SizedBox(height: 14),
                  DkTextFieldCard(label: 'Address', required: true, value: v.mailAddress,
                      onChange: (val) => n.update('mailAddress', val)),
                  const SizedBox(height: 12),
                  DkTextFieldCard(label: 'Address line 2', required: true, value: v.mailAddress2,
                      onChange: (val) => n.update('mailAddress2', val)),
                  const SizedBox(height: 12),
                  DkSelectFieldCard(label: 'Country', required: true,
                      value: v.mailCountry, options: countries,
                      onChange: (val) => n.update('mailCountry', val)),
                  const SizedBox(height: 12),
                  DkTextFieldCard(label: 'Postal Code/ZIP Code', value: v.mailPostal,
                      onChange: (val) => n.update('mailPostal', val)),
                ],
                const SizedBox(height: 12),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 10, 18, 14),
            child: DkButton(label: AppStrings.next, disabled: !valid,
                onPressed: valid ? onNext : null),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String t) => Padding(
        padding: const EdgeInsets.only(top: 8, bottom: 12),
        child: Text(t, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.ink)),
      );
}
