import '../models/asset_status.dart';
import '../models/movement.dart';

/// Sample movements / approval requests for the "ເຄື່ອນໄຫວ" tab.
const List<Movement> kMockMovements = [
  Movement(
    id: 'OP-1001',
    group: MovementGroup.transfer,
    type: MovementType.internalTransfer,
    status: AssetStatus.pending,
    assetSummary: 'Dell XPS 15',
    assetCount: 1,
    totalValue: 15500000,
    requestedBy: 'Admin AIDC Tech',
    date: '08/06/2026',
    fromParty: 'ຫ້ອງການໄອທີ',
    toParty: 'ທີມອອກແບບ',
  ),
  Movement(
    id: 'OP-1002',
    group: MovementGroup.transfer,
    type: MovementType.companyTransfer,
    status: AssetStatus.requested,
    assetSummary: '3 ຊັບສິນ',
    assetCount: 3,
    totalValue: 31700000,
    requestedBy: 'Admin AIDC Tech',
    date: '07/06/2026',
    fromParty: 'AIDC Tech',
    toParty: 'AIDC Trading',
  ),
  Movement(
    id: 'OP-2001',
    group: MovementGroup.holder,
    type: MovementType.assign,
    status: AssetStatus.completed,
    assetSummary: 'iPhone 14 Pro',
    assetCount: 1,
    totalValue: 9500000,
    requestedBy: 'Head of Accounting',
    date: '05/06/2026',
    toParty: 'ນ. ວາລີ',
  ),
];
