/// State of an approval step or an overall approval flow.
///
/// Ported from the `statusCfg` map in the design reference's approval timeline.
enum ApprovalStatus {
  created('created', 'ສ້າງແລ້ວ'),
  pending('pending', 'ລໍຖ້າ'),
  approved('approved', 'ອະນຸມັດແລ້ວ'),
  rejected('rejected', 'ຖືກປະຕິເສດ'),

  /// Earlier in the chain than the current step — not yet reached.
  waiting('waiting', 'ຍັງບໍ່ເຖິງ'),

  /// CEO has been informed but approval is not required.
  acknowledged('acknowledged', 'CEO ຮັບຮູ້'),

  /// This step is not needed for the operation.
  notRequired('notRequired', 'ບໍ່ຈຳເປັນ'),

  cancelled('cancelled', 'ຍົກເລີກ');

  const ApprovalStatus(this.key, this.label);

  final String key;
  final String label;

  bool get isTerminal =>
      this == approved || this == rejected || this == cancelled;

  static ApprovalStatus fromKey(String? key) {
    return ApprovalStatus.values.firstWhere(
      (s) => s.key == key,
      orElse: () => ApprovalStatus.waiting,
    );
  }
}
