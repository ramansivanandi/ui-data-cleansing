import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class DkTopNav extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBack;
  final VoidCallback? onClose;
  final bool dark;

  const DkTopNav({
    super.key,
    required this.title,
    this.onBack,
    this.onClose,
    this.dark = false,
  });

  @override
  Size get preferredSize => const Size.fromHeight(48);

  @override
  Widget build(BuildContext context) {
    final fg = dark ? Colors.white : AppColors.ink;
    final btnStyle = IconButton.styleFrom(
      foregroundColor: fg,
      iconSize: 20,
      padding: EdgeInsets.zero,
      minimumSize: const Size(36, 36),
      shape: const CircleBorder(),
    );

    return SafeArea(
      bottom: false,
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          children: [
            if (onBack != null)
              IconButton(
                style: btnStyle,
                onPressed: onBack,
                icon: const Icon(Icons.chevron_left_rounded),
              )
            else
              const SizedBox(width: 36),
            Expanded(
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: fg,
                ),
              ),
            ),
            if (onClose != null)
              IconButton(
                style: btnStyle,
                onPressed: onClose,
                icon: const Icon(Icons.close_rounded),
              )
            else
              const SizedBox(width: 36),
          ],
        ),
      ),
    );
  }
}
