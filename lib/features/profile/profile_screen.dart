import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../data/mock/mock_users.dart';

/// Profile tab. Shows the signed-in (mock) identity and a logout action that
/// returns to the login screen.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = kCurrentUser;

    return AppScaffold(
      title: AppStrings.tabProfile,
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          AppCard(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: AppColors.primaryXLight,
                  child: Text(
                    user.initials,
                    style: AppTextStyles.title.copyWith(color: AppColors.primary),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user.name, style: AppTextStyles.title),
                      const SizedBox(height: 2),
                      Text(user.position, style: AppTextStyles.bodySmall),
                      Text(
                        '${user.company} · ${user.role.displayName}',
                        style: AppTextStyles.caption,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            padding: EdgeInsets.zero,
            child: ListTile(
              leading: const Icon(Icons.logout, color: AppColors.danger),
              title: Text(
                AppStrings.logout,
                style: AppTextStyles.bodyStrong.copyWith(color: AppColors.danger),
              ),
              onTap: () => context.go(AppRoute.login.path),
            ),
          ),
        ],
      ),
    );
  }
}
