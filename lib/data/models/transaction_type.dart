/// Financial / ownership transactions on assets.
///
/// Distinct from `MovementType` (which covers internal moves / holder changes).
enum TransactionType {
  lease('lease', 'ສັນຍາເຊົ່າ'),
  sale('sale', 'ການຂາຍ'),
  interCompanyTransfer('interCompanyTransfer', 'ໂອນຍ້າຍລະຫວ່າງບໍລິສັດ');

  const TransactionType(this.key, this.label);

  final String key;
  final String label;

  static TransactionType fromKey(String? key) {
    return TransactionType.values.firstWhere(
      (t) => t.key == key,
      orElse: () => TransactionType.lease,
    );
  }
}
