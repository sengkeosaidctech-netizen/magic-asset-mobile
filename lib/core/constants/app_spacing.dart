/// Spacing & radius design tokens.
///
/// The reference UI is built on a 4px grid with generously rounded corners.
/// Using these constants keeps padding/radii consistent across screens.
abstract final class AppSpacing {
  AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 28;

  // Corner radii
  static const double radiusSm = 10;
  static const double radiusMd = 14;
  static const double radiusLg = 18;
  static const double radiusPill = 999;

  /// The reference design is a 390px-wide phone frame. Used to cap content
  /// width when the app runs on wide targets (web / desktop).
  static const double maxContentWidth = 440;
}
