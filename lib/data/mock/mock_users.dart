import '../models/app_user.dart';
import '../models/user_role.dart';

/// One mock user per role, covering the full approval chain.
const List<AppUser> kMockUsers = [
  AppUser(
    id: 'U-ADMIN-TECH',
    name: 'ທ. ສຸລິຍາ ແກ້ວມະນີ',
    role: UserRole.adminTech,
    company: 'AIDC Tech',
    position: 'IT Asset Administrator',
    employeeCode: '1001',
    email: 'admin.tech@aidc.la',
  ),
  AppUser(
    id: 'U-ADMIN-TRADING',
    name: 'ນ. ຈັນທະລາ ສີສະຫວາດ',
    role: UserRole.adminTrading,
    company: 'AIDC Trading',
    position: 'Asset Administrator',
    employeeCode: '2001',
    email: 'admin.trading@aidc.la',
  ),
  AppUser(
    id: 'U-HEAD-BU',
    name: 'ທ. ວິໄລ ພົງສະຫວັນ',
    role: UserRole.headBU,
    company: 'AIDC Tech',
    position: 'Head of Business Unit',
    employeeCode: '1100',
    email: 'head.bu@aidc.la',
  ),
  AppUser(
    id: 'U-ACCOUNTING',
    name: 'ນ. ດາວວັນ ໄຊຍະວົງ',
    role: UserRole.accounting,
    company: 'AIDC Group',
    position: 'Head of Accounting',
    employeeCode: '9001',
    email: 'head.accounting@aidc.la',
  ),
  AppUser(
    id: 'U-CEO',
    name: 'ທ. ອານຸພາບ ວົງສະຫວ່າງ',
    role: UserRole.ceo,
    company: 'AIDC Group',
    position: 'Chief Executive Officer',
    employeeCode: '0001',
    email: 'ceo@aidc.la',
  ),
];

/// Convenience: the currently "signed-in" mock user (Phase 2 default).
final AppUser kCurrentUser = kMockUsers.first;
