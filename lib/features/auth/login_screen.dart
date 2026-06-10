import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/session/session_scope.dart';
import '../../core/widgets/app_button.dart';
import '../../data/mock/mock_users.dart';
import '../../data/models/app_user.dart';

/// Login screen for the prototype.
///
/// There is no real authentication: the user picks one of the mock roles and
/// taps "login". The selection becomes the active [AppSession] user, and the
/// router redirect forwards to the home shell.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  AppUser? _selected;

  void _login() {
    final user = _selected;
    if (user == null) return;
    // Sets the active session user; the router redirect takes us to /home.
    SessionScope.of(context).login(user);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints:
                const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.xl),
              children: [
                const SizedBox(height: AppSpacing.xl),
                const _Branding(),
                const SizedBox(height: 40),
                Text(
                  AppStrings.selectRole,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: Colors.white.withValues(alpha: 0.7),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                for (final user in kMockUsers) ...[
                  _RoleOption(
                    user: user,
                    selected: user == _selected,
                    onTap: () => setState(() => _selected = user),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],
                const SizedBox(height: AppSpacing.lg),
                AppButton(
                  label: AppStrings.login,
                  icon: Icons.login,
                  variant: AppButtonVariant.secondary,
                  onPressed: _selected == null ? null : _login,
                ),
                const SizedBox(height: AppSpacing.xl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// App logo, name and subtitle on the navy hero.
class _Branding extends StatelessWidget {
  const _Branding();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 84,
          height: 84,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: AppRadius.brLg,
          ),
          child: const Icon(Icons.inventory_2_outlined,
              size: 40, color: Colors.white),
        ),
        const SizedBox(height: AppSpacing.xl),
        const Text(
          AppStrings.appName,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          AppStrings.appSubtitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            color: Colors.white.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }
}

/// A selectable mock-user / role row on the login screen.
class _RoleOption extends StatelessWidget {
  const _RoleOption({
    required this.user,
    required this.selected,
    required this.onTap,
  });

  final AppUser user;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected
          ? Colors.white
          : Colors.white.withValues(alpha: 0.08),
      borderRadius: AppRadius.brMd,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.brMd,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.md,
          ),
          decoration: BoxDecoration(
            borderRadius: AppRadius.brMd,
            border: Border.all(
              color: selected
                  ? AppColors.accentLight
                  : Colors.white.withValues(alpha: 0.15),
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: selected
                    ? AppColors.primaryXLight
                    : Colors.white.withValues(alpha: 0.15),
                child: Text(
                  user.initials,
                  style: AppTextStyles.label.copyWith(
                    color: selected ? AppColors.primary : Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.role.displayName,
                      style: AppTextStyles.bodyStrong.copyWith(
                        color: selected ? AppColors.textPrimary : Colors.white,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      '${user.name} · ${user.company}',
                      style: AppTextStyles.caption.copyWith(
                        color: selected
                            ? AppColors.textSecondary
                            : Colors.white.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: selected
                    ? AppColors.accentLight
                    : Colors.white.withValues(alpha: 0.4),
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
