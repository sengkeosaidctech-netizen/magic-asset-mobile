import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';

import 'user_role.dart';

/// An authenticated app user.
class AppUser extends Equatable {
  const AppUser({
    required this.id,
    required this.name,
    required this.role,
    required this.company,
    required this.position,
    this.employeeCode,
    this.email,
  });

  final String id;
  final String name;
  final UserRole role;

  /// Company the user belongs to (e.g. `"AIDC Tech"`).
  final String company;

  /// Job title, e.g. `"IT Administrator"`.
  final String position;

  final String? employeeCode;
  final String? email;

  /// Initials for avatar fallbacks.
  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first.characters.first;
    return parts.first.characters.first + parts.last.characters.first;
  }

  @override
  List<Object?> get props => [id];
}
