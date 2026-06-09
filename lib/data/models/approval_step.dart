import 'package:equatable/equatable.dart';

import 'approval_status.dart';

/// A single node in an approval timeline (e.g. Head of BU → Accounting → CEO).
class ApprovalStep extends Equatable {
  const ApprovalStep({
    required this.roleLabel,
    required this.status,
    this.approverName,
    this.date,
    this.time,
    this.note,
  });

  /// Display label of the approving role, e.g. `"Head of BU"`.
  final String roleLabel;

  final ApprovalStatus status;
  final String? approverName;
  final String? date;
  final String? time;

  /// Optional reason — typically populated on rejection.
  final String? note;

  @override
  List<Object?> get props => [roleLabel, status, approverName, date, time];
}
