import 'package:flutter/material.dart';

import '../../data/models/asset_status.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';

/// A small pill that renders an [AssetStatus] with its semantic colors and
/// Lao label. Mirrors the `bdg()` helper in the design reference.
class StatusBadge extends StatelessWidget {
  const StatusBadge(this.status, {super.key});

  final AssetStatus status;

  ({Color fg, Color bg, IconData icon}) get _style {
    return switch (status) {
      AssetStatus.active => (
          fg: AppColors.statusActive,
          bg: AppColors.statusActiveBg,
          icon: Icons.check_circle_outline,
        ),
      AssetStatus.completed => (
          fg: AppColors.statusActive,
          bg: AppColors.statusActiveBg,
          icon: Icons.done_all,
        ),
      AssetStatus.inUse => (
          fg: AppColors.statusInUse,
          bg: AppColors.statusInUseBg,
          icon: Icons.person_outline,
        ),
      AssetStatus.requested => (
          fg: AppColors.statusInUse,
          bg: AppColors.statusInUseBg,
          icon: Icons.schedule,
        ),
      AssetStatus.repair => (
          fg: AppColors.statusRepair,
          bg: AppColors.statusRepairBg,
          icon: Icons.build_outlined,
        ),
      AssetStatus.inRepair => (
          fg: AppColors.statusRepair,
          bg: AppColors.statusRepairBg,
          icon: Icons.build_outlined,
        ),
      AssetStatus.disposed => (
          fg: AppColors.statusDisposed,
          bg: AppColors.statusDisposedBg,
          icon: Icons.delete_outline,
        ),
      AssetStatus.cancelled => (
          fg: AppColors.statusDisposed,
          bg: AppColors.statusDisposedBg,
          icon: Icons.cancel_outlined,
        ),
      AssetStatus.pending => (
          fg: AppColors.statusPending,
          bg: AppColors.statusPendingBg,
          icon: Icons.schedule,
        ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final s = _style;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: s.bg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(s.icon, size: 12, color: s.fg),
          const SizedBox(width: 4),
          Text(
            status.label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: s.fg,
            ),
          ),
        ],
      ),
    );
  }
}
