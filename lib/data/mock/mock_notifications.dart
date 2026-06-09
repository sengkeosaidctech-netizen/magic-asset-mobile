import '../models/notification_item.dart';

/// Sample notifications for the profile area.
const List<NotificationItem> kMockNotifications = [
  NotificationItem(
    id: 'N-1',
    title: 'ຄຳຮ້ອງໂອນຍ້າຍໃໝ່',
    body: 'OP-1002 ລໍຖ້າການອະນຸມັດຈາກທ່ານ',
    time: '10 ນາທີກ່ອນ',
  ),
  NotificationItem(
    id: 'N-2',
    title: 'ການມອບໝາຍສຳເລັດ',
    body: 'iPhone 14 Pro ຖືກມອບໃຫ້ ນ. ວາລີ ແລ້ວ',
    time: '2 ຊົ່ວໂມງກ່ອນ',
    read: true,
  ),
];
