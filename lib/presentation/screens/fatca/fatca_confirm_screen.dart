import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../providers/fatca_provider.dart';
import '../../widgets/dk_button.dart';
import '../../widgets/dk_top_nav.dart';

class FatcaConfirmScreen extends ConsumerWidget {
  final VoidCallback onBack;
  final VoidCallback onClose;
  final Future<void> Function() onConfirm;

  const FatcaConfirmScreen({
    super.key,
    required this.onBack,
    required this.onClose,
    required this.onConfirm,
  });

  String _fmt(String d) {
    final parts = d.split('-');
    if (parts.length == 3) return '${parts[0]}/${parts[1]}/${parts[2]}';
    return d;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final v = ref.watch(fatcaW8NotifierProvider);
    final rows = [
      ['Full name', v.fullName],
      ['U.S. TIN (SSN or ITIN)', v.usTin],
      ['Foreign TIN', v.foreignTinRequired == 'Yes' ? v.foreignTin : '—'],
      ['Reference number', v.referenceNo],
      ['Date of birth', _fmt(v.dob)],
      ['Town / City', v.townCity],
      ['Address', v.address],
      ['Different mailing address?', v.diffMailing],
      ['Beneficial owner residence', v.beneficialResidence],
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

class ConfirmReviewLayout extends StatefulWidget {
  final String title;
  final List<List<String>> rows;
  final VoidCallback onBack;
  final VoidCallback onClose;
  final Future<void> Function() onConfirm;

  const ConfirmReviewLayout({
    super.key,
    required this.title,
    required this.rows,
    required this.onBack,
    required this.onClose,
    required this.onConfirm,
  });

  @override
  State<ConfirmReviewLayout> createState() => _ConfirmReviewLayoutState();
}

class _ConfirmReviewLayoutState extends State<ConfirmReviewLayout> {
  bool _loading = false;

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
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          DkTopNav(title: widget.title, onBack: widget.onBack, onClose: widget.onClose),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 8),
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                          color: const Color(0xFF0D2048).withAlpha(10),
                          blurRadius: 2),
                    ],
                  ),
                  child: Column(
                    children: [
                      for (int i = 0; i < widget.rows.length; i++) ...[
                        if (i > 0) Divider(height: 1, color: AppColors.line),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(widget.rows[i][0],
                                  style: const TextStyle(
                                      fontSize: 11.5, color: AppColors.muted)),
                              const SizedBox(height: 3),
                              Text(
                                widget.rows[i][1].isEmpty ? '—' : widget.rows[i][1],
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: (widget.rows[i][1].isEmpty ||
                                          widget.rows[i][1] == '—')
                                      ? AppColors.subtle
                                      : AppColors.ink,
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
