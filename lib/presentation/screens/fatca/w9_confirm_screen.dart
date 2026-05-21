import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_strings.dart';
import '../../providers/fatca_provider.dart';
import 'fatca_confirm_screen.dart';

class W9ConfirmScreen extends ConsumerWidget {
  final VoidCallback onBack;
  final VoidCallback onClose;
  final Future<void> Function() onConfirm;

  const W9ConfirmScreen({
    super.key,
    required this.onBack,
    required this.onClose,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final v = ref.watch(fatcaW9NotifierProvider);
    final rows = [
      ['Full name', v.fullName],
      ['Business name', v.businessName],
      ['Federal Tax Classification', v.federalTaxClass],
      ['Address', v.address],
      ['Town / City', v.townCity],
      ['Account number', v.accountNumber],
      ['Social security number', v.ssn],
      ['Employer identification number', v.ein],
    ];

    return ConfirmReviewLayout(
      title: AppStrings.confirmYourData,
      onBack: onBack,
      onClose: onClose,
      onConfirm: onConfirm,
      rows: rows,
    );
  }
}
