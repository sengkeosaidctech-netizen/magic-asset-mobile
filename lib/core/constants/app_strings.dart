/// User-facing strings (Lao). Centralised so screens never hardcode copy.
///
/// Only the strings needed for the Phase 1 scaffold are defined here; feature
/// screens will add their own as they are built out.
abstract final class AppStrings {
  AppStrings._();

  static const String appName = 'MAGIC ASSET';
  static const String appTagline = 'ລະບົບຄຸ້ມຄອງຊັບສິນ';

  // ── Bottom navigation tabs ─────────────────────────────────────────────
  static const String tabHome = 'ໜ້າຫຼັກ';
  static const String tabAssets = 'ຊັບສິນ';
  static const String tabScan = 'ສະແກນ';
  static const String tabMovement = 'ເຄື່ອນໄຫວ';
  static const String tabProfile = 'ໂປຣໄຟລ';

  // ── Auth ───────────────────────────────────────────────────────────────
  static const String login = 'ເຂົ້າສູ່ລະບົບ';
  static const String logout = 'ອອກຈາກລະບົບ';

  // ── Generic / placeholders ─────────────────────────────────────────────
  static const String comingSoon = 'ກຳລັງພັດທະນາ';
}
