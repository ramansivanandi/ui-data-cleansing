import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../providers/lookup_provider.dart';
import '../../providers/tax_provider.dart';
import '../../widgets/dk_bottom_sheet.dart';
import '../../widgets/dk_button.dart';
import '../../widgets/dk_field_card.dart';
import '../../widgets/dk_info_footer.dart';
import '../../widgets/dk_top_nav.dart';
import '../../widgets/dk_yes_no_toggle.dart';

class TaxResidenceScreen extends ConsumerWidget {
  final VoidCallback onBack;
  final VoidCallback onClose;
  final VoidCallback onNext;

  const TaxResidenceScreen({
    super.key,
    required this.onBack,
    required this.onClose,
    required this.onNext,
  });

  static const _countries = ['Qatar', 'UAE', 'Saudi Arabia', 'India', 'Egypt', 'Lebanon', 'UK', 'USA', 'Germany', 'Morocco', 'Canada'];
  static const _reasons = ['Not issued by this country', 'Unable to obtain', 'Not legally required'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final v = ref.watch(taxNotifierProvider);
    final n = ref.read(taxNotifierProvider.notifier);
    final countries = ref.watch(lookupProvider('COUNTRY')).valueOrNull ?? _countries;
    final reasons = ref.watch(lookupProvider('TIN_REASON')).valueOrNull ?? _reasons;
    final tinYes = v.tinAvailable == 'Yes';
    final tinNo = v.tinAvailable == 'No';
    final needsExplanation = tinNo && v.reason == 'Unable to obtain';

    final valid = v.taxCountry.isNotEmpty &&
        ((tinYes && v.tin.isNotEmpty) ||
            (tinNo && v.reason.isNotEmpty && (!needsExplanation || v.explanation.isNotEmpty)));

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          DkTopNav(title: AppStrings.selfTaxDeclaration, onBack: onBack, onClose: onClose),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 12),
              children: [
                const DkInfoBanner(
                  text: 'Enter the countries where you pay tax and your Tax Identification Number (TIN) for each.',
                ),
                const SizedBox(height: 14),
                DkSelectFieldCard(
                  label: 'Country / Jurisdiction of tax residence',
                  required: true,
                  value: v.taxCountry,
                  options: countries,
                  onChange: (val) => n.update('taxCountry', val),
                ),
                const SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.only(left: 2, bottom: 10),
                  child: Text('Is TIN available?',
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.ink)),
                ),
                DkYesNoToggle(value: v.tinAvailable, onChange: (val) => n.update('tinAvailable', val)),
                if (tinYes) ...[
                  const SizedBox(height: 14),
                  DkTextFieldCard(
                    label: 'TIN',
                    required: true,
                    value: v.tin,
                    onChange: (val) => n.update('tin', val),
                  ),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: () => showDkBottomSheet(
                      context: context,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const DkBottomSheetHandle(),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(18, 4, 18, 8),
                            child: Column(
                              children: [
                                DkButton(label: AppStrings.uploadFromGallery, onPressed: () {
                                  Navigator.pop(context);
                                  n.update('tinDocName', 'Tax_document_gallery.jpg');
                                }),
                                const SizedBox(height: 10),
                                DkButton(label: AppStrings.takePhoto, variant: DkButtonVariant.outline,
                                    onPressed: () {
                                  Navigator.pop(context);
                                  n.update('tinDocName', 'Tax_document_photo.jpg');
                                }),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    child: Container(
                      width: double.infinity,
                      constraints: const BoxConstraints(minHeight: 152),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withAlpha(15),
                        border: Border.all(color: AppColors.accent.withAlpha(140), width: 1.5),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.credit_card_outlined,
                              color: AppColors.primary, size: 28),
                          const SizedBox(height: 10),
                          Text(
                            v.tinDocName ?? 'Passport / TIN ID / Tax document',
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                if (tinNo) ...[
                  const SizedBox(height: 14),
                  DkSelectFieldCard(
                    label: needsExplanation ? 'Reason option' : 'Reason',
                    required: true,
                    value: v.reason,
                    options: reasons,
                    onChange: (val) => n.update('reason', val),
                  ),
                  if (needsExplanation) ...[
                    const SizedBox(height: 14),
                    DkTextFieldCard(
                      label: 'Explanation',
                      required: true,
                      value: v.explanation,
                      onChange: (val) => n.update('explanation', val),
                    ),
                  ],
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
