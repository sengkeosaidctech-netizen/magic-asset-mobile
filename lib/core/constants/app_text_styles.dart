import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Typography scale built on **Noto Sans Lao** so Lao script (with its stacked
/// vowels and tone marks) renders correctly.
///
/// A generous [_laoHeight] line-height gives the tall Lao diacritics room to
/// breathe. All styles default to [AppColors.textPrimary]; pass a `color` to
/// `copyWith` where a different tone is needed.
abstract final class AppTextStyles {
  AppTextStyles._();

  /// Line height tuned for Lao stacking marks.
  static const double _laoHeight = 1.4;

  static TextStyle _style({
    required double size,
    required FontWeight weight,
    Color color = AppColors.textPrimary,
    double? letterSpacing,
    double? height,
  }) {
    return GoogleFonts.notoSansLao(
      fontSize: size,
      fontWeight: weight,
      color: color,
      letterSpacing: letterSpacing,
      height: height ?? _laoHeight,
    );
  }

  /// Resolve the Noto Sans Lao text theme over a [base] (used in the app theme).
  static TextTheme textTheme(TextTheme base) =>
      GoogleFonts.notoSansLaoTextTheme(base);

  // ── Scale ───────────────────────────────────────────────────────────────
  static TextStyle get display =>
      _style(size: 28, weight: FontWeight.w900, letterSpacing: 0.5);
  static TextStyle get h1 => _style(size: 22, weight: FontWeight.w800);
  static TextStyle get h2 => _style(size: 18, weight: FontWeight.w800);
  static TextStyle get title => _style(size: 16, weight: FontWeight.w700);
  static TextStyle get body => _style(size: 14, weight: FontWeight.w500);
  static TextStyle get bodyStrong => _style(size: 14, weight: FontWeight.w700);
  static TextStyle get bodySmall =>
      _style(size: 13, weight: FontWeight.w500, color: AppColors.textSecondary);
  static TextStyle get label => _style(size: 12, weight: FontWeight.w700);
  static TextStyle get caption =>
      _style(size: 11, weight: FontWeight.w600, color: AppColors.textTertiary);
}
