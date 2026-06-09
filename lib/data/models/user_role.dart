/// Roles that drive permissions and which approval queues a user sees.
///
/// Derived from the role checks in the design reference (`isAdminRole`,
/// `isAccounting`, `isCEO`, `isHeadBU`).
enum UserRole {
  adminTech('adminTech', 'Admin AIDC Tech'),
  adminTrading('adminTrading', 'Admin AIDC Trading'),
  accounting('accounting', 'Head of Accounting'),
  headBU('headBU', 'Head of BU'),
  ceo('ceo', 'CEO');

  const UserRole(this.key, this.displayName);

  final String key;
  final String displayName;

  bool get isAdmin => this == adminTech || this == adminTrading;
  bool get canOperate => isAdmin || this == accounting;

  static UserRole fromKey(String? key) {
    return UserRole.values.firstWhere(
      (r) => r.key == key,
      orElse: () => UserRole.adminTech,
    );
  }
}
