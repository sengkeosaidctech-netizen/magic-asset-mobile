import 'package:equatable/equatable.dart';

import 'asset_status.dart';

/// High-level category of a movement / operation.
enum MovementGroup {
  transfer('transfer'),
  holder('holder'),
  transaction('transaction');

  const MovementGroup(this.key);
  final String key;
}

/// Specific operation type within a [MovementGroup].
enum MovementType {
  internalTransfer('internal', 'ໂອນຍ້າຍພາຍໃນ'),
  companyTransfer('company', 'ໂອນຍ້າຍລະຫວ່າງບໍລິສັດ'),
  assign('assign', 'ມອບໝາຍ'),
  returned('return', 'ສົ່ງຄືນ'),
  forward('forward', 'ສົ່ງຕໍ່'),
  lease('lease', 'ໃຫ້ເຊົ່າ'),
  sale('sale', 'ຂາຍ');

  const MovementType(this.key, this.label);
  final String key;
  final String label;
}

/// An asset movement / approval request (a row in the "ເຄື່ອນໄຫວ" tab).
///
/// In the reference these are "operations" spanning transfers, holder changes
/// and transactions. Phase 1 captures the common header fields; per-asset
/// snapshots are summarized by [assetSummary] / [assetCount].
class Movement extends Equatable {
  const Movement({
    required this.id,
    required this.group,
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
  final MovementGroup group;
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

  @override
  List<Object?> get props => [id];
}
