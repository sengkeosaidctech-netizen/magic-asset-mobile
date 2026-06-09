/// Lifecycle status of an asset / operation.
///
/// Mirrors the status config (`SC`) in the design reference. Each value carries
/// the backend [key] and the Lao [label] shown to users. Color resolution is
/// intentionally kept out of the model and lives in the `StatusBadge` widget.
enum AssetStatus {
  active('Active', 'ພ້ອມໃຊ້ງານ'),
  inUse('In Use', 'ກຳລັງໃຊ້ງານ'),
  repair('Repair', 'ກຳລັງສ້ອມ'),
  disposed('Disposed', 'ສະສາງແລ້ວ'),
  pending('Pending', 'ລໍຖ້າດຳເນີນ'),
  completed('Completed', 'ສຳເລັດ'),
  cancelled('Cancelled', 'ຍົກເລີກ'),
  requested('Requested', 'ສົ່ງຄຳຮ້ອງ'),
  inRepair('In Repair', 'ຢູ່ລະຫວ່າງສ້ອມ');

  const AssetStatus(this.key, this.label);

  /// Backend / data key, e.g. `"In Use"`.
  final String key;

  /// Lao display label.
  final String label;

  /// Resolve a status from its backend [key], falling back to [active].
  static AssetStatus fromKey(String? key) {
    return AssetStatus.values.firstWhere(
      (s) => s.key == key,
      orElse: () => AssetStatus.active,
    );
  }
}
