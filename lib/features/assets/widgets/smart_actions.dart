import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../data/models/asset.dart';
import '../../../data/models/asset_status.dart';

/// A single smart action available on an asset.
class _SmartAction {
  const _SmartAction({
    required this.label,
    required this.icon,
    required this.color,
    required this.bg,
    this.operational = true,
  });

  final String label;
  final IconData icon;
  final Color color;
  final Color bg;

  /// Operational actions create asset movements and are admin-only. Read-only
  /// actions (view history / view repair / scan) are available to every role.
  final bool operational;
}

/// Resolves the smart actions for an asset's status, mirroring the reference's
/// `getSmartActions` mapping but limited to the Phase 4 set.
List<_SmartAction> _actionsFor(AssetStatus status) {
  switch (status) {
    case AssetStatus.active:
      return const [
        _SmartAction(
            label: AppStrings.aAssign,
            icon: Icons.person_add_alt_1,
            color: AppColors.primary,
            bg: AppColors.primaryXLight),
        _SmartAction(
            label: AppStrings.aTransfer,
            icon: Icons.swap_horiz,
            color: AppColors.statusInUse,
            bg: AppColors.statusInUseBg),
        _SmartAction(
            label: AppStrings.aRepairReport,
            icon: Icons.build_outlined,
            color: AppColors.statusRepair,
            bg: AppColors.statusRepairBg),
        _SmartAction(
            label: AppStrings.aQrCheck,
            icon: Icons.qr_code_scanner,
            color: AppColors.accent,
            bg: AppColors.primaryXLight,
            operational: false),
      ];
    case AssetStatus.inUse:
      return const [
        _SmartAction(
            label: AppStrings.aReturn,
            icon: Icons.assignment_return_outlined,
            color: AppColors.statusActive,
            bg: AppColors.statusActiveBg),
        _SmartAction(
            label: AppStrings.aForward,
            icon: Icons.send_outlined,
            color: AppColors.primary,
            bg: AppColors.primaryXLight),
        _SmartAction(
            label: AppStrings.aInternalTransfer,
            icon: Icons.swap_horiz,
            color: AppColors.statusInUse,
            bg: AppColors.statusInUseBg),
        _SmartAction(
            label: AppStrings.aCompanyTransfer,
            icon: Icons.business_outlined,
            color: AppColors.primary,
            bg: AppColors.primaryXLight),
        _SmartAction(
            label: AppStrings.aRepairReport,
            icon: Icons.build_outlined,
            color: AppColors.statusRepair,
            bg: AppColors.statusRepairBg),
      ];
    case AssetStatus.repair:
    case AssetStatus.inRepair:
      return const [
        _SmartAction(
            label: AppStrings.aViewRepair,
            icon: Icons.build_outlined,
            color: AppColors.statusRepair,
            bg: AppColors.statusRepairBg,
            operational: false),
        _SmartAction(
            label: AppStrings.aCloseRepair,
            icon: Icons.check_circle_outline,
            color: AppColors.statusActive,
            bg: AppColors.statusActiveBg),
        _SmartAction(
            label: AppStrings.aAttachPhoto,
            icon: Icons.photo_camera_outlined,
            color: AppColors.primary,
            bg: AppColors.primaryXLight),
      ];
    default: // disposed / others
      return const [
        _SmartAction(
            label: AppStrings.aViewHistory,
            icon: Icons.history,
            color: AppColors.statusDisposed,
            bg: AppColors.statusDisposedBg,
            operational: false),
      ];
  }
}

/// Status-aware smart-action grid for an asset.
///
/// [canOperate] gates operational actions: admins get them enabled; approval
/// roles (Head of BU, Head of Accounting, CEO) see them disabled and get a
/// read-only notice, so they can review but never start a movement here.
class SmartActions extends StatelessWidget {
  const SmartActions({
    super.key,
    required this.asset,
    required this.canOperate,
  });

  final Asset asset;
  final bool canOperate;

  void _openPlaceholder(BuildContext context, String label) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: AppRadius.brPill,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Container(
                width: 56,
                height: 56,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.primaryXLight,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.construction,
                    color: AppColors.primary, size: 26),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(label,
                  textAlign: TextAlign.center, style: AppTextStyles.h2),
              const SizedBox(height: AppSpacing.xs),
              Text(AppStrings.actionSheetMessage,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodySmall),
              const SizedBox(height: AppSpacing.xl),
              AppButton(
                label: AppStrings.close,
                variant: AppButtonVariant.secondary,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final actions = _actionsFor(asset.status);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!canOperate) ...[
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.surfaceAlt,
              borderRadius: AppRadius.brMd,
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                const Icon(Icons.visibility_outlined,
                    size: 16, color: AppColors.textSecondary),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(AppStrings.readOnlyActions,
                      style: AppTextStyles.bodySmall),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
        ],
        _ActionGrid(
          actions: actions,
          canOperate: canOperate,
          onTap: (a) => _openPlaceholder(context, a.label),
        ),
      ],
    );
  }
}

/// Lays the actions out two-per-row.
class _ActionGrid extends StatelessWidget {
  const _ActionGrid({
    required this.actions,
    required this.canOperate,
    required this.onTap,
  });

  final List<_SmartAction> actions;
  final bool canOperate;
  final ValueChanged<_SmartAction> onTap;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < actions.length; i += 2) {
      final left = actions[i];
      final right = i + 1 < actions.length ? actions[i + 1] : null;
      rows.add(Padding(
        padding: EdgeInsets.only(
            bottom: i + 2 < actions.length ? AppSpacing.md : 0),
        // IntrinsicHeight gives the row a finite height (the taller tile) so
        // CrossAxisAlignment.stretch can equalise the two tiles. Without it the
        // row inherits the parent ListView's unbounded height and stretch
        // forces an infinite-height layout error (blank screen).
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _ActionTile(
                    action: left, canOperate: canOperate, onTap: onTap),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: right == null
                    ? const SizedBox.shrink()
                    : _ActionTile(
                        action: right, canOperate: canOperate, onTap: onTap),
              ),
            ],
          ),
        ),
      ));
    }
    return Column(children: rows);
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.action,
    required this.canOperate,
    required this.onTap,
  });

  final _SmartAction action;
  final bool canOperate;
  final ValueChanged<_SmartAction> onTap;

  @override
  Widget build(BuildContext context) {
    // Read-only actions are always available; operational ones need permission.
    final enabled = !action.operational || canOperate;

    return Opacity(
      opacity: enabled ? 1 : 0.45,
      child: Material(
        color: AppColors.surface,
        borderRadius: AppRadius.brMd,
        child: InkWell(
          onTap: enabled ? () => onTap(action) : null,
          borderRadius: AppRadius.brMd,
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              borderRadius: AppRadius.brMd,
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: action.bg,
                    borderRadius: AppRadius.brSm,
                  ),
                  child: Icon(action.icon, size: 18, color: action.color),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    action.label,
                    style: AppTextStyles.label,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (!enabled)
                  const Icon(Icons.lock_outline,
                      size: 14, color: AppColors.textTertiary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
