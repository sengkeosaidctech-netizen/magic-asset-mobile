import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_radius.dart';

/// Visual variants for [AppButton].
enum AppButtonVariant {
  /// Deep-navy filled — the main call to action.
  primary,

  /// Light navy-tinted fill — secondary action.
  secondary,

  /// Outlined / ghost.
  outline,

  /// Destructive (red).
  danger,
}

/// The app's standard button. Variants share one shape/size language so calls
/// to action stay consistent across screens.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.expand = true,
    this.loading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final IconData? icon;

  /// Whether the button stretches to fill its parent's width.
  final bool expand;

  /// Shows a spinner and disables interaction.
  final bool loading;

  ({Color bg, Color fg, BorderSide? side}) get _colors {
    return switch (variant) {
      AppButtonVariant.primary =>
        (bg: AppColors.primary, fg: Colors.white, side: null),
      AppButtonVariant.secondary => (
          bg: AppColors.primaryXLight,
          fg: AppColors.primary,
          side: null,
        ),
      AppButtonVariant.outline => (
          bg: Colors.transparent,
          fg: AppColors.primary,
          side: const BorderSide(color: AppColors.borderStrong),
        ),
      AppButtonVariant.danger =>
        (bg: AppColors.danger, fg: Colors.white, side: null),
    };
  }

  @override
  Widget build(BuildContext context) {
    final c = _colors;
    final enabled = onPressed != null && !loading;

    final button = FilledButton(
      onPressed: enabled ? onPressed : null,
      style: FilledButton.styleFrom(
        backgroundColor: c.bg,
        foregroundColor: c.fg,
        disabledBackgroundColor: c.bg.withValues(alpha: 0.5),
        disabledForegroundColor: c.fg.withValues(alpha: 0.8),
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.brMd,
          side: c.side ?? BorderSide.none,
        ),
        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
      ),
      child: loading
          ? SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2, color: c.fg),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 18),
                  const SizedBox(width: 8),
                ],
                Text(label),
              ],
            ),
    );

    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}
