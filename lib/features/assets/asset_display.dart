import 'package:flutter/material.dart';

import '../../core/constants/app_strings.dart';
import '../../data/models/asset.dart';
import '../../data/models/asset_status.dart';

/// Display-only derivations for the Assets module.
///
/// The shared [Asset] model (and its mock data) deliberately stays lean. A few
/// fields the Assets UI needs — company, residual value, "created by",
/// assignment date — are derived here rather than baked into every mock record,
/// keeping the prototype's data layer untouched.
abstract final class AssetDisplay {
  AssetDisplay._();

  /// Whether the asset currently has a real holder (mock data uses `'-'` for
  /// "none").
  static bool hasHolder(Asset a) => a.holder.isNotEmpty && a.holder != '-';

  static bool _has(String? v) => v != null && v.isNotEmpty && v != '-';

  /// Owning company. The mock dataset is entirely AIDC Tech (departments,
  /// holders and locations all sit under it), so that is the accurate default.
  static String company(Asset a) => 'AIDC Tech';

  /// Who registered the asset — admins create asset records.
  static String createdBy(Asset a) => 'Admin AIDC Tech';

  /// Date the asset entered its current holding (proxied by the last-updated
  /// date, falling back to the purchase date).
  static String assignedDate(Asset a) =>
      _has(a.updated) ? a.updated! : (a.buyDate ?? '-');

  /// A rough residual (book) value via straight-line depreciation over a
  /// 5-year life with a 10% salvage floor. Disposed assets are worth nothing.
  /// This is mock arithmetic for display only.
  static int residualValue(Asset a) {
    if (a.status == AssetStatus.disposed) return 0;
    final bought = _parseDate(a.buyDate);
    if (bought == null) return a.price;
    final now = DateTime.now();
    final months = (now.year - bought.year) * 12 + (now.month - bought.month);
    if (months <= 0) return a.price; // brand new / future-dated mock record
    const lifeMonths = 60;
    final salvage = a.price * 0.10;
    final depreciated = a.price - (a.price / lifeMonths) * months;
    return (depreciated < salvage ? salvage : depreciated).round();
  }

  /// Parses a `DD/MM/YYYY` mock date, or `null` if it can't be read.
  static DateTime? _parseDate(String? raw) {
    if (!_has(raw)) return null;
    final parts = raw!.split('/');
    if (parts.length != 3) return null;
    final d = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    final y = int.tryParse(parts[2]);
    if (d == null || m == null || y == null) return null;
    return DateTime(y, m, d);
  }

  /// An icon for the asset's category / equipment, mirroring the reference's
  /// `catIc` mapping.
  static IconData categoryIcon(Asset a) {
    final c = a.category;
    final e = a.equipment.toLowerCase();
    if (c.contains('ຍານ') || c.contains('ລົດ')) return Icons.directions_car;
    if (c.contains('ສື່ສານ') || e.contains('phone')) return Icons.smartphone;
    if (c.contains('ສື່ໂສດ') || e.contains('projector')) return Icons.videocam;
    if (c.contains('ໄຟ') || e.contains('ups')) {
      return Icons.battery_charging_full;
    }
    if (e.contains('monitor')) return Icons.monitor;
    if (e.contains('printer')) return Icons.print;
    if (e.contains('tablet') || e.contains('ipad')) return Icons.tablet_mac;
    if (e.contains('mouse')) return Icons.mouse;
    if (e.contains('desktop')) return Icons.desktop_windows;
    if (e.contains('usb')) return Icons.usb;
    if (c.contains('ໄອທີ') || e.contains('laptop')) return Icons.laptop_mac;
    return Icons.inventory_2_outlined;
  }
}

/// The status filter shown as chips on the asset list. `all` matches everything;
/// the rest match one (or more) [AssetStatus] values.
enum AssetFilter {
  all(AppStrings.filterAll, null),
  available(AppStrings.filterAvailable, {AssetStatus.active}),
  inUse(AppStrings.filterInUse, {AssetStatus.inUse}),
  repair(AppStrings.filterRepair, {AssetStatus.repair, AssetStatus.inRepair}),
  disposed(AppStrings.filterDisposed, {AssetStatus.disposed});

  const AssetFilter(this.label, this._statuses);

  final String label;
  final Set<AssetStatus>? _statuses;

  bool matches(Asset asset) =>
      _statuses == null || _statuses.contains(asset.status);

  /// Count of matching assets in [assets].
  int count(List<Asset> assets) => assets.where(matches).length;
}
