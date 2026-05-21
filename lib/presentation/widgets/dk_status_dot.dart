import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class DkStatusDot extends StatelessWidget {
  final String status;
  const DkStatusDot({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    if (status == 'done') {
      return Container(
        width: 24,
        height: 24,
        decoration: const BoxDecoration(
          color: AppColors.success,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.check_rounded, color: Colors.white, size: 14),
      );
    }
    if (status == 'pending') {
      return Container(
        width: 10,
        height: 10,
        decoration: const BoxDecoration(
          color: AppColors.error,
          shape: BoxShape.circle,
        ),
      );
    }
    return const SizedBox.shrink();
  }
}
