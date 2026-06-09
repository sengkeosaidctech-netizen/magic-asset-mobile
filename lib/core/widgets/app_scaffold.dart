import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';

/// The standard page scaffold.
///
/// Provides a consistent background, an optional [title] app bar with
/// [actions], and centres + width-caps the body on wide targets (web / desktop)
/// so the app keeps its phone-frame proportions. Pass [title] as `null` for a
/// chrome-less page (e.g. the login screen).
class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.body,
    this.title,
    this.actions,
    this.leading,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.backgroundColor,
    this.constrainWidth = true,
    this.safeArea = true,
  });

  final Widget body;
  final String? title;
  final List<Widget>? actions;
  final Widget? leading;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final Color? backgroundColor;

  /// Cap content width on large screens.
  final bool constrainWidth;

  /// Wrap [body] in a [SafeArea].
  final bool safeArea;

  @override
  Widget build(BuildContext context) {
    Widget content = body;

    if (constrainWidth) {
      content = Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
          child: content,
        ),
      );
    }

    if (safeArea) {
      content = SafeArea(top: title == null, child: content);
    }

    return Scaffold(
      backgroundColor: backgroundColor ?? AppColors.surfaceAlt,
      appBar: title == null
          ? null
          : AppBar(title: Text(title!), actions: actions, leading: leading),
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
      body: content,
    );
  }
}
