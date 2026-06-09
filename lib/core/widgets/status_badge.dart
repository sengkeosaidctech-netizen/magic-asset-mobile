import 'package:flutter/material.dart';

import '../../data/models/approval_status.dart';
import '../../data/models/asset_status.dart';
import '../constants/app_colors.dart';
import '../constants/app_radius.dart';

/// A small colored pill conveying state. Construct it from an [AssetStatus]
/// ([StatusBadge.asset]) or an [ApprovalStatus] ([StatusBadge.approval]); both
/// resolve to a semantic color + icon + Lao label.
///
/// Mirrors the `bdg()` / approval `statusCfg` helpers in the design reference.
class StatusBadge extends StatelessWidget {
  const StatusBadge._({
    required this.label,
    required this.fg,
    required this.bg,
    required this.icon,
  });

  final String label;
  final Color fg;
  final Color bg;
  final IconData icon;

  factory StatusBadge.asset(AssetStatus status) {
    final (fg, bg, icon) = switch (status) {
      AssetStatus.active => (
          AppColors.statusActive,
          AppColors.statusActiveBg,
          Icons.check_circle_outline,
        ),
      AssetStatus.completed => (
          AppColors.statusActive,
          AppColors.statusActiveBg,
          Icons.done_all,
        ),
      AssetStatus.inUse => (
          AppColors.statusInUse,
          AppColors.statusInUseBg,
          Icons.person_outline,
        ),
      AssetStatus.requested => (
          AppColors.statusInUse,
          AppColors.statusInUseBg,
          Icons.schedule,
        ),
      AssetStatus.repair || AssetStatus.inRepair => (
          AppColors.statusRepair,
          AppColors.statusRepairBg,
          Icons.build_outlined,
        ),
      AssetStatus.disposed => (
          AppColors.statusDisposed,
          AppColors.statusDisposedBg,
          Icons.delete_outline,
        ),
      AssetStatus.cancelled => (
          AppColors.statusDisposed,
          AppColors.statusDisposedBg,
          Icons.cancel_outlined,
        ),
      AssetStatus.pending => (
          AppColors.statusPending,
          AppColors.statusPendingBg,
          Icons.schedule,
        ),
    };
    return StatusBadge._(label: status.label, fg: fg, bg: bg, icon: icon);
  }

  factory StatusBadge.approval(ApprovalStatus status) {
    final (fg, bg, icon) = switch (status) {
      ApprovalStatus.approved => (
          AppColors.statusActive,
          AppColors.statusActiveBg,
          Icons.check_circle_outline,
        ),
      ApprovalStatus.rejected => (
          AppColors.danger,
          AppColors.dangerBg,
          Icons.cancel_outlined,
        ),
      ApprovalStatus.pending => (
          AppColors.statusRepair,
          AppColors.statusRepairBg,
          Icons.schedule,
        ),
      ApprovalStatus.created => (
          AppColors.primary,
          AppColors.primaryXLight,
          Icons.note_add_outlined,
        ),
      ApprovalStatus.acknowledged => (
          AppColors.statusInUse,
          AppColors.statusInUseBg,
          Icons.visibility_outlined,
        ),
      ApprovalStatus.cancelled => (
          AppColors.statusDisposed,
          AppColors.statusDisposedBg,
          Icons.cancel_outlined,
        ),
      ApprovalStatus.waiting || ApprovalStatus.notRequired => (
          AppColors.textTertiary,
          AppColors.surfaceAlt,
          Icons.remove,
        ),
    };
    return StatusBadge._(label: status.label, fg: fg, bg: bg, icon: icon);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: AppRadius.brPill),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: fg),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}
