import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import 'dk_status_dot.dart';

class DkListCard extends StatelessWidget {
  final List<DkListRow> rows;
  const DkListCard({super.key, required this.rows});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0D2048).withAlpha(10),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        children: [
          for (int i = 0; i < rows.length; i++) ...[
            if (i > 0)
              Divider(height: 1, thickness: 1, color: AppColors.line),
            rows[i],
          ],
        ],
      ),
    );
  }
}

class DkListRow extends StatelessWidget {
  final String icon;
  final String title;
  final String? subtitle;
  final String? status;
  final VoidCallback? onTap;

  const DkListRow({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.status,
    this.onTap,
  });

  IconData _iconData(String name) => switch (name) {
        'user' => Icons.person_outline_rounded,
        'id' => Icons.credit_card_outlined,
        'doc' => Icons.description_outlined,
        'edit-doc' => Icons.edit_document,
        _ => Icons.article_outlined,
      };

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.accentTint,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(_iconData(icon), color: AppColors.primary, size: 18),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: AppColors.ink)),
                  if (subtitle != null) ...[
                    const SizedBox(height: 3),
                    Text(subtitle!,
                        style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.muted)),
                  ],
                ],
              ),
            ),
            if (status != null) ...[
              DkStatusDot(status: status!),
              const SizedBox(width: 8),
            ],
            const Icon(Icons.chevron_right_rounded,
                color: AppColors.subtle, size: 16),
          ],
        ),
      ),
    );
  }
}
