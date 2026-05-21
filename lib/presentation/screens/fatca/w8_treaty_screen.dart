import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../providers/fatca_provider.dart';
import '../../providers/lookup_provider.dart';
import '../../widgets/dk_button.dart';
import '../../widgets/dk_field_card.dart';
import '../../widgets/dk_top_nav.dart';

class W8TreatyScreen extends ConsumerWidget {
  final VoidCallback onBack;
  final VoidCallback onClose;
  final VoidCallback onNext;

  const W8TreatyScreen({super.key, required this.onBack, required this.onClose, required this.onNext});

  static const _countries = ['United States', 'Qatar', 'UAE', 'Saudi Arabia', 'India', 'UK', 'Germany', 'Switzerland', 'Canada'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final v = ref.watch(fatcaW8NotifierProvider);
    final n = ref.read(fatcaW8NotifierProvider.notifier);
    final countries = ref.watch(lookupProvider('COUNTRY')).valueOrNull ?? _countries;
    final valid = v.beneficialResidence.isNotEmpty;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          DkTopNav(title: AppStrings.w8Form, onBack: onBack, onClose: onClose),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 12),
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 8, bottom: 12),
                  child: Text('Claim of tax treaty benefits',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.ink)),
                ),
                DkSelectFieldCard(
                  label: 'Beneficial owner residence', required: true,
                  value: v.beneficialResidence, options: countries,
                  onChange: (val) => n.update('beneficialResidence', val),
                ),
                const SizedBox(height: 4),
                const Text('Enter your country of tax residence (for treaty purposes)',
                    style: TextStyle(fontSize: 11.5, color: AppColors.muted)),
                const SizedBox(height: 12),
                DkTextFieldCard(label: 'Special rates and conditions', value: v.specialRates,
                    onChange: (val) => n.update('specialRates', val)),
                const SizedBox(height: 4),
                const Text('Article and Paragraph (for Special Rates and conditions, if applicable)',
                    style: TextStyle(fontSize: 11.5, color: AppColors.muted)),
                const SizedBox(height: 12),
                DkTextFieldCard(label: 'Percentage rate of withholding', value: v.withholdingRate,
                    onChange: (val) => n.update('withholdingRate', val)),
                const SizedBox(height: 12),
                DkTextFieldCard(label: 'Type of income', value: v.incomeType,
                    onChange: (val) => n.update('incomeType', val)),
                const SizedBox(height: 12),
                DkTextFieldCard(label: 'Treaty eligibility reasons', value: v.treatyReasons,
                    onChange: (val) => n.update('treatyReasons', val)),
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
