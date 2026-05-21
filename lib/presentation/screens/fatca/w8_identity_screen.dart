import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../providers/fatca_provider.dart';
import '../../providers/lookup_provider.dart';
import '../../widgets/dk_button.dart';
import '../../widgets/dk_field_card.dart';
import '../../widgets/dk_top_nav.dart';
import '../../widgets/dk_yes_no_toggle.dart';

class W8IdentityScreen extends ConsumerWidget {
  final VoidCallback onBack;
  final VoidCallback onClose;
  final VoidCallback onNext;

  const W8IdentityScreen({super.key, required this.onBack, required this.onClose, required this.onNext});

  static const _countries = ['Qatar', 'UAE', 'Saudi Arabia', 'India', 'Egypt', 'Lebanon', 'UK', 'USA', 'Germany', 'Morocco'];

  Widget _label(String t) => Padding(
    padding: const EdgeInsets.only(left: 2, bottom: 10, top: 4),
    child: Text(t, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.ink)),
  );

  Widget _section(String t) => Padding(
    padding: const EdgeInsets.only(top: 8, bottom: 12),
    child: Text(t, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.ink)),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final v = ref.watch(fatcaW8NotifierProvider);
    final n = ref.read(fatcaW8NotifierProvider.notifier);
    final countries = ref.watch(lookupProvider('COUNTRY')).valueOrNull ?? _countries;

    final reqOk = v.fullName.isNotEmpty && v.dob.isNotEmpty &&
        v.countryCitizenship.isNotEmpty && v.address.isNotEmpty &&
        v.townCity.isNotEmpty && v.country.isNotEmpty;
    final mailOk = v.diffMailing != 'Yes' || (v.mailAddress.isNotEmpty && v.mailTownCity.isNotEmpty);
    final tinOk = v.foreignTinRequired != 'Yes' || v.foreignTin.isNotEmpty;
    final valid = reqOk && mailOk && tinOk;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          DkTopNav(title: AppStrings.w8Form, onBack: onBack, onClose: onClose),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 12),
              children: [
                _section('Identification of beneficial owner'),
                DkTextFieldCard(label: 'Full name', required: true, value: v.fullName,
                    onChange: (val) => n.update('fullName', val)),
                const SizedBox(height: 4),
                const Text('As per Passport',
                    style: TextStyle(fontSize: 11.5, color: AppColors.muted)),
                const SizedBox(height: 12),
                DkDateFieldCard(label: 'Date of birth', required: true, value: v.dob,
                    onChange: (val) => n.update('dob', val)),
                const SizedBox(height: 12),
                DkSelectFieldCard(label: 'Country of citizenship', required: true,
                    value: v.countryCitizenship, options: countries,
                    onChange: (val) => n.update('countryCitizenship', val)),
                const SizedBox(height: 14),
                _section('Current residence address'),
                DkTextFieldCard(label: 'Address', required: true, value: v.address,
                    onChange: (val) => n.update('address', val)),
                const SizedBox(height: 12),
                DkTextFieldCard(label: 'Town / City / Province / County / State',
                    required: true, value: v.townCity,
                    onChange: (val) => n.update('townCity', val)),
                const SizedBox(height: 12),
                DkSelectFieldCard(label: 'Country', required: true, value: v.country,
                    options: countries, onChange: (val) => n.update('country', val)),
                const SizedBox(height: 18),
                _label('Do you have a different mailing address?'),
                DkYesNoToggle(value: v.diffMailing, onChange: (val) => n.update('diffMailing', val)),
                if (v.diffMailing == 'Yes') ...[
                  const SizedBox(height: 14),
                  DkTextFieldCard(label: 'Address', required: true, value: v.mailAddress,
                      onChange: (val) => n.update('mailAddress', val)),
                  const SizedBox(height: 12),
                  DkTextFieldCard(label: 'Town / City / Province / County / State',
                      required: true, value: v.mailTownCity,
                      onChange: (val) => n.update('mailTownCity', val)),
                ],
                const SizedBox(height: 14),
                _section('Tax information'),
                DkTextFieldCard(label: 'U.S. TIN (SSN or ITIN)', value: v.usTin,
                    onChange: (val) => n.update('usTin', val)),
                const SizedBox(height: 14),
                _label('Foreign TIN required?'),
                DkYesNoToggle(value: v.foreignTinRequired,
                    onChange: (val) => n.update('foreignTinRequired', val)),
                if (v.foreignTinRequired == 'Yes') ...[
                  const SizedBox(height: 14),
                  DkTextFieldCard(label: 'Foreign TIN', required: true, value: v.foreignTin,
                      onChange: (val) => n.update('foreignTin', val)),
                  const SizedBox(height: 12),
                  DkTextFieldCard(label: 'Reference number', value: v.referenceNo,
                      onChange: (val) => n.update('referenceNo', val)),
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
}
