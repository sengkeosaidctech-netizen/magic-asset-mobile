import 'package:flutter/widgets.dart';

/// Corner-radius design tokens.
///
/// The reference UI leans on generously rounded corners; these values keep
/// cards, buttons, chips and sheets consistent.
abstract final class AppRadius {
  AppRadius._();

  static const double sm = 10;
  static const double md = 14;
  static const double lg = 18;
  static const double xl = 24;

  /// Fully rounded (pills, badges, avatars).
  static const double pill = 999;

  // Convenience `BorderRadius` getters.
  static BorderRadius get brSm => BorderRadius.circular(sm);
  static BorderRadius get brMd => BorderRadius.circular(md);
  static BorderRadius get brLg => BorderRadius.circular(lg);
  static BorderRadius get brXl => BorderRadius.circular(xl);
  static BorderRadius get brPill => BorderRadius.circular(pill);
}
