import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../providers/fatca_provider.dart';
import '../../widgets/dk_button.dart';
import '../../widgets/dk_field_card.dart';
import '../../widgets/dk_top_nav.dart';

class W9TinScreen extends ConsumerWidget {
  final VoidCallback onBack;
  final VoidCallback onClose;
  final VoidCallback onNext;

  const W9TinScreen({super.key, required this.onBack, required this.onClose, required this.onNext});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final v = ref.watch(fatcaW9NotifierProvider);
    final n = ref.read(fatcaW9NotifierProvider.notifier);
    final valid = v.ssn.isNotEmpty;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          DkTopNav(title: AppStrings.w9Form, onBack: onBack, onClose: onClose),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 12),
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 8, bottom: 12),
                  child: Text('Taxpayer identification number (TIN)',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.ink)),
                ),
                DkTextFieldCard(
                  label: 'Social security number', required: true, value: v.ssn,
                  keyboardType: TextInputType.number,
                  onChange: (val) => n.update('ssn', val),
                ),
                const SizedBox(height: 12),
                DkTextFieldCard(
                  label: 'Employer identification number', value: v.ein,
                  keyboardType: TextInputType.number,
                  onChange: (val) => n.update('ein', val),
                ),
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
