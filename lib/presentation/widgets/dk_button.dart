import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

enum DkButtonVariant { primary, outline, ghost }

class DkButton extends StatelessWidget {
  final String label;
  final DkButtonVariant variant;
  final VoidCallback? onPressed;
  final bool disabled;
  final Widget? leadingIcon;
  final Color? backgroundColor;
  final Color? foregroundColor;

  const DkButton({
    super.key,
    required this.label,
    this.variant = DkButtonVariant.primary,
    this.onPressed,
    this.disabled = false,
    this.leadingIcon,
    this.backgroundColor,
    this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final (bg, fg, border) = switch (variant) {
      DkButtonVariant.primary => (
          disabled ? AppColors.disabledBg : (backgroundColor ?? AppColors.primary),
          disabled ? AppColors.disabledFg : (foregroundColor ?? Colors.white),
          BorderSide.none,
        ),
      DkButtonVariant.outline => (
          backgroundColor ?? Colors.white,
          foregroundColor ?? AppColors.primary,
          const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      DkButtonVariant.ghost => (
          Colors.transparent,
          foregroundColor ?? AppColors.muted,
          BorderSide.none,
        ),
    };

    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: (disabled || onPressed == null) ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: fg,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
            side: border,
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.005,
          ),
          disabledBackgroundColor: AppColors.disabledBg,
          disabledForegroundColor: AppColors.disabledFg,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (leadingIcon != null) ...[leadingIcon!, const SizedBox(width: 8)],
            Text(label),
          ],
        ),
      ),
    );
  }
}
