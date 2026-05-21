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

class W9IdentityScreen extends ConsumerWidget {
  final VoidCallback onBack;
  final VoidCallback onClose;
  final VoidCallback onNext;

  const W9IdentityScreen({super.key, required this.onBack, required this.onClose, required this.onNext});

  static const _taxClasses = [
    'Individual / Sole proprietor', 'C Corporation', 'S Corporation',
    'Partnership', 'Trust / Estate', 'LLC', 'Other'
  ];
  static const _llcTypes = ['C corporation', 'S corporation', 'Partnership'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final v = ref.watch(fatcaW9NotifierProvider);
    final n = ref.read(fatcaW9NotifierProvider.notifier);
    final taxClasses = ref.watch(lookupProvider('FEDERAL_TAX_CLASS')).valueOrNull ?? _taxClasses;
    final llcTypes = ref.watch(lookupProvider('LLC_SUBTYPE')).valueOrNull ?? _llcTypes;
    final isLLC = v.federalTaxClass == 'LLC';
    final valid = v.fullName.isNotEmpty && v.federalTaxClass.isNotEmpty &&
        v.address.isNotEmpty && v.townCity.isNotEmpty;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          DkTopNav(title: AppStrings.w9Form, onBack: onBack, onClose: onClose),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 12),
              children: [
                DkTextFieldCard(label: 'Full name', required: true, value: v.fullName,
                    onChange: (val) => n.update('fullName', val)),
                const SizedBox(height: 4),
                const Text('As shown in your income tax return',
                    style: TextStyle(fontSize: 11.5, color: AppColors.muted)),
                const SizedBox(height: 12),
                DkTextFieldCard(label: 'Business name', value: v.businessName,
                    onChange: (val) => n.update('businessName', val)),
                const SizedBox(height: 4),
                const Text('Disregarded entity name, if different from above.',
                    style: TextStyle(fontSize: 11.5, color: AppColors.muted)),
                const SizedBox(height: 12),
                DkSelectFieldCard(label: 'Federal Tax Classification', required: true,
                    value: v.federalTaxClass, options: taxClasses,
                    onChange: (val) => n.update('federalTaxClass', val)),
                if (isLLC) ...[
                  const SizedBox(height: 10),
                  Row(
                    children: llcTypes.map((opt) {
                      final sel = v.llcSubtype == opt;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () => n.update('llcSubtype', opt),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 150),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            height: 38,
                            decoration: BoxDecoration(
                              color: sel ? AppColors.accent : Colors.transparent,
                              border: Border.all(color: sel ? AppColors.accent : AppColors.accent),
                              borderRadius: BorderRadius.circular(99),
                            ),
                            alignment: Alignment.center,
                            child: Text(opt,
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: sel ? FontWeight.w600 : FontWeight.w500,
                                    color: sel ? Colors.white : AppColors.accent)),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
                const SizedBox(height: 18),
                Padding(
                  padding: const EdgeInsets.only(left: 2, bottom: 10),
                  child: Text('Foreign partners, owners, or beneficiaries?',
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.ink)),
                ),
                DkYesNoToggle(value: v.foreignBeneficiaries,
                    onChange: (val) => n.update('foreignBeneficiaries', val)),
                const SizedBox(height: 14),
                DkTextFieldCard(label: 'Exempt payee code', value: v.exemptPayeeCode,
                    onChange: (val) => n.update('exemptPayeeCode', val)),
                const SizedBox(height: 12),
                DkTextFieldCard(label: 'Exemption from FATCA reporting code', value: v.exemptFatcaCode,
                    onChange: (val) => n.update('exemptFatcaCode', val)),
                const SizedBox(height: 12),
                DkTextFieldCard(label: 'Requester\'s name and address', value: v.requesterNameAddress,
                    onChange: (val) => n.update('requesterNameAddress', val)),
                const SizedBox(height: 10),
                DkTextFieldCard(label: 'Address', required: true, value: v.address,
                    onChange: (val) => n.update('address', val)),
                const SizedBox(height: 12),
                DkTextFieldCard(label: 'Town / City / Province / County / State',
                    required: true, value: v.townCity,
                    onChange: (val) => n.update('townCity', val)),
                const SizedBox(height: 12),
                DkTextFieldCard(label: 'Account number', value: v.accountNumber,
                    onChange: (val) => n.update('accountNumber', val)),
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
