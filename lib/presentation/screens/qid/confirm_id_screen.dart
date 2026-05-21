import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../widgets/dk_button.dart';
import '../../widgets/dk_qid_card.dart';
import '../../widgets/dk_top_nav.dart';


class ConfirmIdScreen extends StatelessWidget {
  final bool showBoth;
  final VoidCallback onBack;
  final VoidCallback onClose;
  final VoidCallback onSubmit;
  final VoidCallback onReplace;

  const ConfirmIdScreen({
    super.key,
    this.showBoth = false,
    required this.onBack,
    required this.onClose,
    required this.onSubmit,
    required this.onReplace,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          DkTopNav(
            title: AppStrings.confirmIdentification,
            onBack: onBack,
            onClose: onClose,
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 12),
              children: [
                _ReplaceCard(child: const DkQidCard(side: 'front')),
                if (showBoth) ...[
                  const SizedBox(height: 12),
                  _ReplaceCard(child: const DkQidCard(side: 'back')),
                ],
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 14),
            child: Column(
              children: [
                _TermsText(),
                const SizedBox(height: 14),
                DkButton(
                  label: AppStrings.submit,
                  onPressed: onSubmit,
                ),
                const SizedBox(height: 10),
                DkButton(
                  label: showBoth ? AppStrings.retake : AppStrings.replace,
                  variant: DkButtonVariant.outline,
                  onPressed: onReplace,
                  leadingIcon: showBoth
                      ? const Icon(Icons.camera_alt_outlined, size: 18)
                      : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TermsText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: AppColors.muted,
        ),
        children: [
          const TextSpan(text: '${AppStrings.termsAccept} '),
          const TextSpan(
            text: AppStrings.terms,
            style: TextStyle(
              color: AppColors.primary,
              decoration: TextDecoration.underline,
            ),
          ),
        ],
      ),
    );
  }
}

class _ReplaceCard extends StatelessWidget {
  final Widget child;
  const _ReplaceCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppColors.line),
            borderRadius: BorderRadius.circular(14),
          ),
          child: child,
        ),
        Positioned(
          top: 14,
          right: 14,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(235),
              borderRadius: BorderRadius.circular(99),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0D2048).withAlpha(46),
                  blurRadius: 3,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: const Text(
              'Replace',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
