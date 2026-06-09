import 'package:equatable/equatable.dart';

/// An employee who can hold / receive assets.
class Employee extends Equatable {
  const Employee({
    required this.code,
    required this.name,
    required this.department,
    this.position,
    this.company,
  });

  /// Short numeric employee code used for lookups (e.g. `"1024"`).
  final String code;
  final String name;
  final String department;
  final String? position;
  final String? company;

  @override
  List<Object?> get props => [code];
}
