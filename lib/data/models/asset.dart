import 'package:equatable/equatable.dart';

import 'asset_status.dart';

/// A single physical asset in the register.
///
/// Field set is derived from the `ASSETS` records in the design reference.
/// Phase 1 keeps the most meaningful fields; more can be added as feature
/// screens require them.
class Asset extends Equatable {
  const Asset({
    required this.id,
    required this.assetCode,
    required this.name,
    required this.category,
    required this.equipment,
    required this.brand,
    required this.serialNumber,
    required this.price,
    required this.status,
    required this.holder,
    required this.department,
    required this.location,
    this.condition,
    this.buyDate,
    this.qrCode,
    this.updated,
  });

  final String id;
  final String assetCode;
  final String name;
  final String category;
  final String equipment;
  final String brand;
  final String serialNumber;

  /// Value in LAK.
  final int price;

  final AssetStatus status;
  final String holder;
  final String department;
  final String location;

  final String? condition;
  final String? buyDate;
  final String? qrCode;
  final String? updated;

  @override
  List<Object?> get props => [id, assetCode];
}
