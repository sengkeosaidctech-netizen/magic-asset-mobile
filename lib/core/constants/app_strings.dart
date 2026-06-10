/// User-facing strings (Lao). Centralised so screens never hardcode copy.
///
/// Only the strings needed for the Phase 1 scaffold are defined here; feature
/// screens will add their own as they are built out.
abstract final class AppStrings {
  AppStrings._();

  static const String appName = 'MAGIC ASSET';
  static const String appTagline = 'ລະບົບຄຸ້ມຄອງຊັບສິນ';
  static const String appSubtitle = 'ລະບົບຈັດການຊັບສິນ';

  // ── Bottom navigation tabs ─────────────────────────────────────────────
  static const String tabHome = 'ໜ້າຫຼັກ';
  static const String tabAssets = 'ຊັບສິນ';
  static const String tabScan = 'ສະແກນ';
  static const String tabMovement = 'ເຄື່ອນໄຫວ';
  static const String tabProfile = 'ໂປຣໄຟລ໌';

  // ── Auth / role selector ───────────────────────────────────────────────
  static const String login = 'ເຂົ້າສູ່ລະບົບ';
  static const String logout = 'ອອກຈາກລະບົບ';
  static const String selectRole = 'ເລືອກບົດບາດເພື່ອເຂົ້າສູ່ລະບົບ';
  static const String switchRole = 'ສະຫຼັບຜູ້ໃຊ້ (ສຳລັບທົດສອບ)';

  // ── Home dashboard ─────────────────────────────────────────────────────
  static const String greeting = 'ສະບາຍດີ';
  static const String dashOverview = 'ພາບລວມຊັບສິນ';
  static const String sectionAssetStatus = 'ສະຖານະຊັບສິນ';
  static const String sectionApprovals = 'ການອະນຸມັດ';
  static const String statTotalAssets = 'ຊັບສິນທັງໝົດ';
  static const String statInUse = 'ກຳລັງໃຊ້ງານ';
  static const String statAvailable = 'ພ້ອມໃຊ້ງານ';
  static const String statRepair = 'ກຳລັງສ້ອມ';
  static const String statPending = 'ລໍຖ້າອະນຸມັດ';
  static const String statApproved = 'ອະນຸມັດແລ້ວ';
  static const String statRejected = 'ຖືກປະຕິເສດ';

  // ── Movement tabs (role-based) ─────────────────────────────────────────
  static const String mvTransfer = 'ໂອນຍ້າຍ';
  static const String mvAssignReturn = 'ມອບ-ຄືນ';
  static const String mvInterCompany = 'ໂອນລະຫວ່າງບໍ';
  static const String mvTransaction = 'ທຸລະກຳ';
  static const String mvHistory = 'ປະຫວັດ';

  // ── Generic / placeholders ─────────────────────────────────────────────
  static const String comingSoon = 'ກຳລັງພັດທະນາ';
}
