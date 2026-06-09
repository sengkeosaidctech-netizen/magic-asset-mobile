import '../models/approval_status.dart';
import '../models/approval_step.dart';
import '../models/asset_transaction.dart';
import '../models/transaction_type.dart';

/// Lease agreements.
const List<AssetTransaction> kMockLeaseTransactions = [
  AssetTransaction(
    id: 'LSE-2026-001',
    type: TransactionType.lease,
    status: ApprovalStatus.approved,
    assetCodes: ['AST-0013'],
    assetSummary: 'Dell Latitude 7440',
    totalValue: 18500000,
    createdBy: 'ທ. ສຸລິຍາ ແກ້ວມະນີ',
    createdByCompany: 'AIDC Tech',
    date: '02/06/2026',
    counterparty: 'COSI Namphu',
    leaseMonths: 12,
    monthlyRate: 850000,
    note: 'ສັນຍາເຊົ່າແບບ 12 ເດືອນ',
    approvalFlow: [
      ApprovalStep(
        roleLabel: 'ຜູ້ສ້າງລາຍການ',
        status: ApprovalStatus.created,
        approverName: 'ທ. ສຸລິຍາ ແກ້ວມະນີ',
        date: '02/06/2026',
        time: '09:12',
      ),
      ApprovalStep(
        roleLabel: 'Head of BU',
        status: ApprovalStatus.approved,
        approverName: 'ທ. ວິໄລ ພົງສະຫວັນ',
        date: '02/06/2026',
        time: '11:40',
      ),
      ApprovalStep(
        roleLabel: 'Head of Accounting',
        status: ApprovalStatus.approved,
        approverName: 'ນ. ດາວວັນ ໄຊຍະວົງ',
        date: '03/06/2026',
        time: '08:55',
      ),
    ],
  ),
  AssetTransaction(
    id: 'LSE-2026-002',
    type: TransactionType.lease,
    status: ApprovalStatus.pending,
    assetCodes: ['AST-0018'],
    assetSummary: 'Meeting Room Projector',
    totalValue: 7800000,
    createdBy: 'ນ. ຈັນທະລາ ສີສະຫວາດ',
    createdByCompany: 'AIDC Trading',
    date: '06/06/2026',
    counterparty: 'AIDC Greenfarm',
    leaseMonths: 6,
    monthlyRate: 400000,
    approvalFlow: [
      ApprovalStep(
        roleLabel: 'ຜູ້ສ້າງລາຍການ',
        status: ApprovalStatus.created,
        approverName: 'ນ. ຈັນທະລາ ສີສະຫວາດ',
        date: '06/06/2026',
        time: '14:20',
      ),
      ApprovalStep(
        roleLabel: 'Head of BU',
        status: ApprovalStatus.pending,
        date: '',
        time: '',
      ),
      ApprovalStep(
        roleLabel: 'Head of Accounting',
        status: ApprovalStatus.waiting,
      ),
    ],
  ),
];

/// Asset sales.
const List<AssetTransaction> kMockSaleTransactions = [
  AssetTransaction(
    id: 'SAL-2026-001',
    type: TransactionType.sale,
    status: ApprovalStatus.approved,
    assetCodes: ['AST-0012'],
    assetSummary: 'Old Desktop PC',
    totalValue: 450000,
    salePrice: 450000,
    createdBy: 'ທ. ສຸລິຍາ ແກ້ວມະນີ',
    createdByCompany: 'AIDC Tech',
    date: '28/05/2026',
    counterparty: 'ທ. ບຸນມີ (ພະນັກງານ)',
    note: 'ຂາຍຊັບສິນເສື່ອມສະພາບ',
    approvalFlow: [
      ApprovalStep(
        roleLabel: 'ຜູ້ສ້າງລາຍການ',
        status: ApprovalStatus.created,
        approverName: 'ທ. ສຸລິຍາ ແກ້ວມະນີ',
        date: '28/05/2026',
        time: '10:05',
      ),
      ApprovalStep(
        roleLabel: 'Head of Accounting',
        status: ApprovalStatus.approved,
        approverName: 'ນ. ດາວວັນ ໄຊຍະວົງ',
        date: '29/05/2026',
        time: '09:30',
      ),
    ],
  ),
  AssetTransaction(
    id: 'SAL-2026-002',
    type: TransactionType.sale,
    status: ApprovalStatus.rejected,
    assetCodes: ['AST-0011'],
    assetSummary: 'Projector Epson',
    totalValue: 3000000,
    salePrice: 3000000,
    createdBy: 'ນ. ຈັນທະລາ ສີສະຫວາດ',
    createdByCompany: 'AIDC Trading',
    date: '30/05/2026',
    counterparty: 'ຮ້ານ ໄອທີ ພລາຊ່າ',
    approvalFlow: [
      ApprovalStep(
        roleLabel: 'ຜູ້ສ້າງລາຍການ',
        status: ApprovalStatus.created,
        approverName: 'ນ. ຈັນທະລາ ສີສະຫວາດ',
        date: '30/05/2026',
        time: '15:48',
      ),
      ApprovalStep(
        roleLabel: 'Head of Accounting',
        status: ApprovalStatus.rejected,
        approverName: 'ນ. ດາວວັນ ໄຊຍະວົງ',
        date: '31/05/2026',
        time: '10:12',
        note: 'ຊັບສິນຍັງໃຊ້ໄດ້ ຄວນສ້ອມແທນການຂາຍ',
      ),
    ],
  ),
];

/// Inter-company transfers (ownership moves between group companies).
const List<AssetTransaction> kMockTransferTransactions = [
  AssetTransaction(
    id: 'ICT-2026-001',
    type: TransactionType.interCompanyTransfer,
    status: ApprovalStatus.pending,
    assetCodes: ['AST-CAR-001'],
    assetSummary: 'Toyota Camry 2.5 Hybrid',
    totalValue: 680000000,
    createdBy: 'ທ. ສຸລິຍາ ແກ້ວມະນີ',
    createdByCompany: 'AIDC Tech',
    date: '05/06/2026',
    counterparty: 'AIDC Trading',
    toCompany: 'AIDC Trading',
    note: 'ມູນຄ່າສູງ — ຕ້ອງການການອະນຸມັດຈາກ CEO',
    approvalFlow: [
      ApprovalStep(
        roleLabel: 'ຜູ້ສ້າງລາຍການ',
        status: ApprovalStatus.created,
        approverName: 'ທ. ສຸລິຍາ ແກ້ວມະນີ',
        date: '05/06/2026',
        time: '08:30',
      ),
      ApprovalStep(
        roleLabel: 'Head of Accounting',
        status: ApprovalStatus.approved,
        approverName: 'ນ. ດາວວັນ ໄຊຍະວົງ',
        date: '05/06/2026',
        time: '13:15',
      ),
      ApprovalStep(
        roleLabel: 'CEO',
        status: ApprovalStatus.pending,
      ),
    ],
  ),
  AssetTransaction(
    id: 'ICT-2026-002',
    type: TransactionType.interCompanyTransfer,
    status: ApprovalStatus.approved,
    assetCodes: ['AST-0007', 'AST-0008', 'AST-0009'],
    assetSummary: '3 ຊັບສິນ',
    totalValue: 19900000,
    createdBy: 'ທ. ສຸລິຍາ ແກ້ວມະນີ',
    createdByCompany: 'AIDC Tech',
    date: '01/06/2026',
    counterparty: 'AIDC Logistic',
    toCompany: 'AIDC Logistic',
    approvalFlow: [
      ApprovalStep(
        roleLabel: 'ຜູ້ສ້າງລາຍການ',
        status: ApprovalStatus.created,
        approverName: 'ທ. ສຸລິຍາ ແກ້ວມະນີ',
        date: '01/06/2026',
        time: '09:00',
      ),
      ApprovalStep(
        roleLabel: 'Head of Accounting',
        status: ApprovalStatus.approved,
        approverName: 'ນ. ດາວວັນ ໄຊຍະວົງ',
        date: '01/06/2026',
        time: '16:42',
      ),
      ApprovalStep(
        roleLabel: 'CEO',
        status: ApprovalStatus.acknowledged,
        approverName: 'ທ. ອານຸພາບ ວົງສະຫວ່າງ',
        date: '02/06/2026',
        time: '10:00',
      ),
    ],
  ),
];

/// All transactions combined.
const List<AssetTransaction> kMockTransactions = [
  ...kMockLeaseTransactions,
  ...kMockSaleTransactions,
  ...kMockTransferTransactions,
];
