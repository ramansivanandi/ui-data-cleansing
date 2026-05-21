import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../providers/profile_provider.dart';
import '../../widgets/dk_info_footer.dart';
import '../../widgets/dk_list_card.dart';
import '../../widgets/dk_top_nav.dart';

class ProfileScreen extends ConsumerWidget {
  final void Function(String key) onItemTap;

  const ProfileScreen({super.key, required this.onItemTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(profileNotifierProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          DkTopNav(title: AppStrings.profileTitle),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              children: [
                for (final section in state.sections) ...[
                  if (section.title != null) ...[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(6, 14, 6, 8),
                      child: Text(
                        section.title!,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.muted,
                        ),
                      ),
                    ),
                  ],
                  DkListCard(
                    rows: section.items.map((item) {
                      final status =
                          state.statuses[item.key] ?? item.status;
                      return DkListRow(
                        icon: item.icon,
                        title: item.label,
                        subtitle: item.subtitle,
                        status: status,
                        onTap: () => onItemTap(item.key),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 4),
                ],
                const SizedBox(height: 4),
                const DkInfoFooter(text: AppStrings.profileFooter),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
