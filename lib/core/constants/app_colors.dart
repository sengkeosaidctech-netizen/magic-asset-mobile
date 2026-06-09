import 'package:flutter/material.dart';

/// Central color palette for MAGIC ASSET.
///
/// Ported from the design reference (`references/magic_asset_v3.html`, the `C`
/// object). The brand is built around a deep navy primary with a teal accent
/// and a small set of semantic status colors.
abstract final class AppColors {
  AppColors._();

  // ── Primary brand — deep navy ──────────────────────────────────────────
  static const Color primary = Color(0xFF003049);
  static const Color primaryMid = Color(0xFF00415F);
  static const Color primaryLight = Color(0xFF005C7A);
  static const Color primaryXLight = Color(0xFFE6F1F5);
  static const Color primaryXXLight = Color(0xFFF3F8FA);

  // ── Dark backgrounds ───────────────────────────────────────────────────
  static const Color navy = Color(0xFF001D2E);
  static const Color navyMid = Color(0xFF00263A);

  // ── Accent ─────────────────────────────────────────────────────────────
  static const Color accent = Color(0xFF0A6F8F);
  static const Color accentLight = Color(0xFF2A9DB8);

  // ── Surfaces ───────────────────────────────────────────────────────────
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceAlt = Color(0xFFF7FAFA);
  static const Color border = Color(0xFFE3ECEF);
  static const Color borderStrong = Color(0xFFC9D8DD);

  // ── Text ───────────────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF001D2E);
  static const Color textSecondary = Color(0xFF3B5968);
  static const Color textTertiary = Color(0xFF7F9AA6);

  // ── Status — foreground / background pairs ─────────────────────────────
  static const Color statusActive = Color(0xFF0F766E);
  static const Color statusActiveBg = Color(0xFFE6F6F3);
  static const Color statusInUse = Color(0xFF005C7A);
  static const Color statusInUseBg = Color(0xFFE6F1F5);
  static const Color statusRepair = Color(0xFFB45309);
  static const Color statusRepairBg = Color(0xFFFFF4E6);
  static const Color statusDisposed = Color(0xFF5B6B73);
  static const Color statusDisposedBg = Color(0xFFEEF3F5);
  static const Color statusPending = Color(0xFFA16207);
  static const Color statusPendingBg = Color(0xFFFFF7D6);

  // ── Danger ─────────────────────────────────────────────────────────────
  static const Color danger = Color(0xFFB42318);
  static const Color dangerBg = Color(0xFFFDECEC);
}
