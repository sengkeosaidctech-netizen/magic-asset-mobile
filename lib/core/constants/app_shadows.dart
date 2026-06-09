import 'package:flutter/widgets.dart';

/// Soft elevation tokens.
///
/// Ported from the design reference's `box-shadow` values — all tinted with the
/// brand navy (`rgba(0,48,73,…)`) so shadows read as part of the palette rather
/// than flat grey.
abstract final class AppShadows {
  AppShadows._();

  /// Default resting shadow for cards.
  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x0F003049), // rgba(0,48,73,.06)
      blurRadius: 16,
      offset: Offset(0, 6),
    ),
  ];

  /// Slightly stronger — for raised / pressed cards and bottom sheets.
  static const List<BoxShadow> cardStrong = [
    BoxShadow(
      color: Color(0x14003049), // rgba(0,48,73,.08)
      blurRadius: 16,
      offset: Offset(0, 6),
    ),
  ];

  /// The floating scan button.
  static const List<BoxShadow> fab = [
    BoxShadow(
      color: Color(0x4C003049), // rgba(0,48,73,.30)
      blurRadius: 14,
      offset: Offset(0, 4),
    ),
  ];

  /// Top border shadow for the bottom navigation bar.
  static const List<BoxShadow> nav = [
    BoxShadow(
      color: Color(0x0D0C2233), // rgba(12,34,51,.05)
      blurRadius: 4,
      offset: Offset(0, -1),
    ),
  ];

  /// Large diffuse shadow for modals / dialogs.
  static const List<BoxShadow> modal = [
    BoxShadow(
      color: Color(0x290C2233), // rgba(12,34,51,.16)
      blurRadius: 40,
      offset: Offset(0, 4),
    ),
  ];
}
