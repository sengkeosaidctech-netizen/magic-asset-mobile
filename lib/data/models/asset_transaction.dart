import 'package:equatable/equatable.dart';

import 'approval_status.dart';
import 'approval_step.dart';
import 'transaction_type.dart';

/// A financial / ownership transaction over one or more assets — lease, sale or
/// inter-company transfer — together with its approval timeline.
///
/// Type-specific fields are nullable and only meaningful for the matching
/// [type] (e.g. [monthlyRate]/[leaseMonths] for [TransactionType.lease]).
class AssetTransaction extends Equatable {
  const AssetTransaction({
    required this.id,
    required this.type,
    required this.status,
    required this.assetCodes,
    required this.assetSummary,
    required this.totalValue,
    required this.createdBy,
    required this.createdByCompany,
    required this.date,
    this.approvalFlow = const [],
    this.counterparty,
    this.toCompany,
    this.note,
    this.leaseMonths,
    this.monthlyRate,
    this.salePrice,
  });

  final String id;
  final TransactionType type;
  final ApprovalStatus status;

  /// Asset codes involved in this transaction.
  final List<String> assetCodes;

  /// Short label of the assets, e.g. `"Toyota Camry"` or `"3 ຊັບສິນ"`.
  final String assetSummary;

  /// Headline value in LAK (sale price, total asset value, etc.).
  final int totalValue;

  final String createdBy;
  final String createdByCompany;
  final String date;

  /// Ordered approval steps.
  final List<ApprovalStep> approvalFlow;

  /// The other party: lessee (lease), buyer (sale), receiving company name.
  final String? counterparty;

  /// Destination company — inter-company transfer only.
  final String? toCompany;

  final String? note;

  // ── Lease-specific ───────────────────────────────────────────────────────
  final int? leaseMonths;
  final int? monthlyRate;

  // ── Sale-specific ──────────────────────────────────────────────────────
  final int? salePrice;

  int get assetCount => assetCodes.length;

  @override
  List<Object?> get props => [id];
}
