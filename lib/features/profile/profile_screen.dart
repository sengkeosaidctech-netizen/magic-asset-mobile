import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/session/session_scope.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/section_header.dart';
import '../../data/mock/mock_users.dart';
import '../../data/models/app_user.dart';

/// Profile tab. Shows the signed-in (mock) identity, an in-app role switcher
/// for previewing each role, and a logout action.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = SessionScope.of(context);
    final user = session.currentUser;
    if (user == null) return const SizedBox.shrink();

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
                    style:
                        AppTextStyles.title.copyWith(color: AppColors.primary),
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
          const SizedBox(height: AppSpacing.xl),

          // ── Role / user switcher (prototype only) ────────────────────
          const SectionHeader(title: AppStrings.switchRole),
          const SizedBox(height: AppSpacing.md),
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (var i = 0; i < kMockUsers.length; i++) ...[
                  if (i > 0) const Divider(height: 1),
                  _UserSwitchTile(
                    user: kMockUsers[i],
                    selected: kMockUsers[i] == user,
                    onTap: () => session.switchUser(kMockUsers[i]),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          // ── Logout ───────────────────────────────────────────────────
          AppCard(
            padding: EdgeInsets.zero,
            child: ListTile(
              leading: const Icon(Icons.logout, color: AppColors.danger),
              title: Text(
                AppStrings.logout,
                style:
                    AppTextStyles.bodyStrong.copyWith(color: AppColors.danger),
              ),
              // Clearing the session triggers the router redirect to /login.
              onTap: session.logout,
            ),
          ),
        ],
      ),
    );
  }
}

/// A selectable row in the role switcher.
class _UserSwitchTile extends StatelessWidget {
  const _UserSwitchTile({
    required this.user,
    required this.selected,
    required this.onTap,
  });

  final AppUser user;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        radius: 18,
        backgroundColor:
            selected ? AppColors.primary : AppColors.primaryXLight,
        child: Text(
          user.initials,
          style: AppTextStyles.label.copyWith(
            color: selected ? Colors.white : AppColors.primary,
          ),
        ),
      ),
      title: Text(user.role.displayName, style: AppTextStyles.bodyStrong),
      subtitle: Text('${user.name} · ${user.company}',
          style: AppTextStyles.caption),
      trailing: selected
          ? const Icon(Icons.check_circle, color: AppColors.primary, size: 22)
          : const Icon(Icons.circle_outlined,
              color: AppColors.textTertiary, size: 22),
    );
  }
}
