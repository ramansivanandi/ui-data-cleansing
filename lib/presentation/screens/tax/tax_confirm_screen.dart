import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../providers/tax_provider.dart';
import '../../widgets/dk_button.dart';
import '../../widgets/dk_top_nav.dart';

class TaxConfirmScreen extends ConsumerStatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onClose;
  final Future<void> Function() onConfirm;

  const TaxConfirmScreen({
    super.key,
    required this.onBack,
    required this.onClose,
    required this.onConfirm,
  });

  @override
  ConsumerState<TaxConfirmScreen> createState() => _TaxConfirmScreenState();
}

class _TaxConfirmScreenState extends ConsumerState<TaxConfirmScreen> {
  bool _loading = false;

  String _fmt(String d) {
    final parts = d.split('-');
    if (parts.length == 3) return '${parts[0]}/${parts[1]}/${parts[2]}';
    return d;
  }

  Future<void> _handleConfirm() async {
    setState(() => _loading = true);
    try {
      await widget.onConfirm();
    } catch (_) {
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final v = ref.watch(taxNotifierProvider);
    final rows = [
      ['Family name or surname', v.familyName],
      ['Title', v.title],
      ['First or given name', v.firstName],
      ['Date of birth', _fmt(v.dob)],
      ['Place of birth', v.placeOfBirth],
      ['Address', v.address],
      ['Town / City / Province / County / State', v.townCity],
      ['Do you have a different mailing address?', v.diffMailing],
      ['Country of tax residence', v.taxCountry],
      ['Is TIN available?', v.tinAvailable],
      if (v.tinAvailable == 'Yes') ['TIN', v.tin]
      else ...[
        ['Reason', v.reason],
        if (v.reason == 'Unable to obtain') ['Explanation', v.explanation],
      ],
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          DkTopNav(title: AppStrings.confirmYourInfo, onBack: widget.onBack, onClose: widget.onClose),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 8),
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(color: const Color(0xFF0D2048).withAlpha(10), blurRadius: 2)
                    ],
                  ),
                  child: Column(
                    children: [
                      for (int i = 0; i < rows.length; i++) ...[
                        if (i > 0) Divider(height: 1, color: AppColors.line),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(rows[i][0],
                                  style: const TextStyle(fontSize: 11.5, color: AppColors.muted)),
                              const SizedBox(height: 3),
                              Text(
                                rows[i][1].isEmpty ? '—' : rows[i][1],
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: rows[i][1].isEmpty ? AppColors.subtle : AppColors.ink,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 10, 18, 14),
            child: DkButton(
              label: _loading ? AppStrings.submitting : AppStrings.confirm,
              disabled: _loading,
              onPressed: _loading ? null : _handleConfirm,
            ),
          ),
        ],
      ),
    );
  }
}
