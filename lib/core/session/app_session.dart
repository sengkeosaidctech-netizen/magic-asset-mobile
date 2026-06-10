import 'package:flutter/foundation.dart';

import '../../data/models/app_user.dart';

/// Holds the currently signed-in (mock) user.
///
/// Deliberately tiny: this is a prototype, so the "session" is just in-memory
/// state with no persistence, backend or token handling. The active [AppUser]
/// drives which tabs and approval queues a role can see across the app.
class AppSession extends ChangeNotifier {
  AppUser? _currentUser;

  /// The signed-in user, or `null` when no one is logged in.
  AppUser? get currentUser => _currentUser;

  bool get isLoggedIn => _currentUser != null;

  /// Sign in as [user].
  void login(AppUser user) {
    _currentUser = user;
    notifyListeners();
  }

  /// Switch the active user without signing out — used by the prototype's
  /// in-app role selector so testers can preview each role's experience.
  void switchUser(AppUser user) {
    if (user == _currentUser) return;
    _currentUser = user;
    notifyListeners();
  }

  /// Sign out and return to the login screen.
  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}

/// Single in-memory session instance shared by the router (for redirects) and
/// the widget tree (via [SessionScope]).
final AppSession appSession = AppSession();
