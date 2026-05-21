import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../widgets/dk_button.dart';
import '../../widgets/dk_qid_card.dart';
import '../../widgets/dk_top_nav.dart';

class IdUploadScreen extends StatelessWidget {
  final String side;
  final VoidCallback onBack;
  final VoidCallback onClose;
  final VoidCallback onPickGallery;
  final VoidCallback onTakePhoto;

  const IdUploadScreen({
    super.key,
    required this.side,
    required this.onBack,
    required this.onClose,
    required this.onPickGallery,
    required this.onTakePhoto,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          DkTopNav(
            title: AppStrings.qatarId,
            onBack: onBack,
            onClose: onClose,
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 12),
              children: [
                if (side == 'back') ...[
                  const DkQidCard(side: 'front'),
                  const SizedBox(height: 14),
                ],
                _IdPlaceholder(
                  label: side == 'back'
                      ? AppStrings.backSide
                      : AppStrings.photo,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 14),
            child: Column(
              children: [
                DkButton(
                  label: AppStrings.browseGallery,
                  variant: DkButtonVariant.outline,
                  onPressed: onPickGallery,
                ),
                const SizedBox(height: 10),
                DkButton(
                  label: AppStrings.takePhoto,
                  variant: DkButtonVariant.outline,
                  onPressed: onTakePhoto,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IdPlaceholder extends StatelessWidget {
  final String label;
  const _IdPlaceholder({required this.label});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.6,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFFAFBFE),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: const Color(0xFFC7D2E5),
            style: BorderStyle.solid,
            width: 1.5,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.photo_size_select_actual_outlined,
                size: 28, color: AppColors.subtle),
            const SizedBox(height: 10),
            Text(label,
                style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.subtle)),
          ],
        ),
      ),
    );
  }
}
