import 'package:equatable/equatable.dart';

/// A company within the group. Used for the company-scope selector.
///
/// The synthetic `all` entry ([Company.all]) represents "all companies".
class Company extends Equatable {
  const Company({required this.key, required this.label});

  final String key;
  final String label;

  bool get isAll => key == 'all';

  static const Company all = Company(key: 'all', label: 'ທັງໝົດ');

  @override
  List<Object?> get props => [key];
}
