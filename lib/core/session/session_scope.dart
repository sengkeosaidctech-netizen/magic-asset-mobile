import 'package:flutter/widgets.dart';

import 'app_session.dart';

/// Exposes the [AppSession] to the widget tree and rebuilds dependents whenever
/// the session changes (login, logout, role switch).
///
/// Read it with `SessionScope.of(context)`.
class SessionScope extends InheritedNotifier<AppSession> {
  const SessionScope({
    super.key,
    required AppSession session,
    required super.child,
  }) : super(notifier: session);

  static AppSession of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<SessionScope>();
    assert(scope != null, 'No SessionScope found in the widget tree.');
    return scope!.notifier!;
  }
}
