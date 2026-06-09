import 'package:equatable/equatable.dart';

import 'asset_status.dart';
import 'movement_type.dart';

export 'movement_type.dart';

/// An asset movement / approval request (a row in the "ເຄື່ອນໄຫວ" tab).
///
/// Captures the common header fields; per-asset detail is summarized by
/// [assetSummary] / [assetCount].
class Movement extends Equatable {
  const Movement({
    required this.id,
    required this.type,
    required this.status,
    required this.assetSummary,
    required this.assetCount,
    required this.totalValue,
    required this.requestedBy,
    required this.date,
    this.fromParty,
    this.toParty,
  });

  final String id;
  final MovementType type;
  final AssetStatus status;

  /// Short human label of the assets involved, e.g. `"3 ຊັບສິນ"`.
  final String assetSummary;
  final int assetCount;

  /// Total value in LAK.
  final int totalValue;

  final String requestedBy;
  final String date;
  final String? fromParty;
  final String? toParty;

  MovementGroup get group => type.group;

  @override
  List<Object?> get props => [id];
}
