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

  // ── Assets module ──────────────────────────────────────────────────────
  static const String assetTabList = 'ລາຍການ';
  static const String assetTabHolding = 'ການຖືຄອງ';

  static const String searchAssetHint = 'ຄົ້ນຫາຊື່ ຫຼື ລະຫັດຊັບສິນ...';
  static const String searchHolderHint = 'ຄົ້ນຫາຜູ້ຖືຄອງ ຫຼື ຊັບສິນ...';

  static const String listUnit = 'ລາຍການ';
  static const String holderUnit = 'ຄົນ';
  static const String noAssetsFound = 'ບໍ່ພົບຊັບສິນ';
  static const String noHoldingsFound = 'ບໍ່ພົບຜູ້ຖືຄອງ';

  // Status filter chips
  static const String filterAll = 'ທັງໝົດ';
  static const String filterAvailable = 'ພ້ອມໃຊ້ງານ';
  static const String filterInUse = 'ກຳລັງໃຊ້ງານ';
  static const String filterRepair = 'ກຳລັງສ້ອມແປງ';
  static const String filterDisposed = 'ສະສາງແລ້ວ';

  // Detail section titles
  static const String assetDetailTitle = 'ລາຍລະອຽດຊັບສິນ';
  static const String sectionBasicInfo = 'ຂໍ້ມູນພື້ນຖານ';
  static const String sectionSmartActions = 'ການດຳເນີນການ';
  static const String sectionTimeline = 'ປະຫວັດວົງຈອນຊີວິດຊັບສິນ';

  // Detail field labels
  static const String fAssetCode = 'ລະຫັດຊັບສິນ';
  static const String fAssetName = 'ຊື່ຊັບສິນ';
  static const String fCategory = 'ໝວດໝູ່';
  static const String fCompany = 'ບໍລິສັດ';
  static const String fStatus = 'ສະຖານະ';
  static const String fHolder = 'ຜູ້ຖືຄອງ';
  static const String fLocation = 'ສະຖານທີ່';
  static const String fDepartment = 'ພະແນກ';
  static const String fCreatedDate = 'ວັນທີສ້າງ';
  static const String fPurchasePrice = 'ລາຄາຊື້';
  static const String fResidualValue = 'ມູນຄ່າຄົງເຫຼືອ';
  static const String fCreatedBy = 'ສ້າງໂດຍ';
  static const String fLastUpdated = 'ອັບເດດລ່າສຸດ';
  static const String fAssignedDate = 'ວັນທີມອບໝາຍ';

  // Smart action labels
  static const String aAssign = 'ມອບໝາຍ';
  static const String aTransfer = 'ໂອນຍ້າຍ';
  static const String aRepairReport = 'ແຈ້ງສ້ອມແປງ';
  static const String aQrCheck = 'ກວດ QR';
  static const String aReturn = 'ຄືນຊັບສິນ';
  static const String aForward = 'ສົ່ງຕໍ່';
  static const String aInternalTransfer = 'ໂອນຍ້າຍພາຍໃນ';
  static const String aCompanyTransfer = 'ໂອນລະຫວ່າງບໍ';
  static const String aViewRepair = 'ເບິ່ງລາຍລະອຽດການສ້ອມ';
  static const String aCloseRepair = 'ປິດການສ້ອມ';
  static const String aAttachPhoto = 'ແນບຮູບຫຼັກຖານ';
  static const String aViewHistory = 'ເບິ່ງປະຫວັດ';

  // Smart action read-only notice (approver roles)
  static const String readOnlyActions =
      'ສິດເບິ່ງຢ່າງດຽວ — ບໍ່ສາມາດດຳເນີນການເຄື່ອນໄຫວຈາກໂມດູນຊັບສິນ';

  // Placeholder action sheet
  static const String actionSheetMessage =
      'ຟັງຊັນນີ້ຈະຖືກພັດທະນາໃນເຟສ Movement';
  static const String close = 'ປິດ';

  // Timeline toggle
  static const String seeAll = 'ເບິ່ງທັງໝົດ';
  static const String collapse = 'ຫຍໍ້ລົງ';

  // ── Generic / placeholders ─────────────────────────────────────────────
  static const String comingSoon = 'ກຳລັງພັດທະນາ';
}
