/// High-level category of an asset movement / operation.
enum MovementGroup {
  transfer('transfer'),
  holder('holder'),
  transaction('transaction');

  const MovementGroup(this.key);
  final String key;
}

/// Specific movement of an asset between holders, locations or companies.
///
/// Financial / ownership operations (lease, sale, inter-company transfer) are
/// modelled separately as `TransactionType` + `AssetTransaction`.
enum MovementType {
  internalTransfer('internal', 'ໂອນຍ້າຍພາຍໃນ', MovementGroup.transfer),
  companyTransfer('company', 'ໂອນຍ້າຍລະຫວ່າງບໍລິສັດ', MovementGroup.transfer),
  assign('assign', 'ມອບໝາຍ', MovementGroup.holder),
  returned('return', 'ສົ່ງຄືນ', MovementGroup.holder),
  forward('forward', 'ສົ່ງຕໍ່', MovementGroup.holder);

  const MovementType(this.key, this.label, this.group);
  final String key;
  final String label;
  final MovementGroup group;
}
