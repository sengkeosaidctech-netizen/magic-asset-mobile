import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/asset.dart';
import '../../../data/models/asset_status.dart';
import '../asset_display.dart';

/// One event on an asset's lifecycle timeline.
class TimelineEvent {
  const TimelineEvent({
    required this.icon,
    required this.color,
    required this.title,
    required this.date,
    this.time,
    this.actor,
    this.note,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String date;
  final String? time;
  final String? actor;
  final String? note;
}

/// Builds a mock lifecycle for [asset] from its existing fields. Events are
/// returned oldest-first (purchase → current state).
List<TimelineEvent> buildAssetTimeline(Asset asset) {
  final events = <TimelineEvent>[
    TimelineEvent(
      icon: Icons.shopping_bag_outlined,
      color: AppColors.primary,
      title: 'ຊື້ເຂົ້າລະບົບ',
      date: asset.buyDate ?? '-',
      actor: AssetDisplay.createdBy(asset),
      note: 'ມູນຄ່າ ${Formatters.currency(asset.price)}',
    ),
  ];

  if (asset.qrCode != null && asset.qrCode != '-') {
    events.add(TimelineEvent(
      icon: Icons.qr_code_2,
      color: AppColors.primaryLight,
      title: 'ສ້າງ QR Code',
      date: asset.buyDate ?? '-',
      actor: 'System',
      note: asset.qrCode,
    ));
  }

  switch (asset.status) {
    case AssetStatus.inUse:
      events.add(TimelineEvent(
        icon: Icons.person_add_alt_1,
        color: AppColors.statusActive,
        title: 'ມອບໝາຍໃຫ້ຜູ້ຖືຄອງ',
        date: AssetDisplay.assignedDate(asset),
        actor: AssetDisplay.createdBy(asset),
        note: 'ມອບໃຫ້ ${asset.holder} · ${asset.department}',
      ));
    case AssetStatus.repair:
    case AssetStatus.inRepair:
      events.add(TimelineEvent(
        icon: Icons.build_outlined,
        color: AppColors.statusRepair,
        title: 'ແຈ້ງສ້ອມແປງ',
        date: asset.updated ?? '-',
        actor: AssetDisplay.hasHolder(asset) ? asset.holder : 'ຊ່າງ IT',
        note: asset.condition,
      ));
    case AssetStatus.disposed:
      events.add(TimelineEvent(
        icon: Icons.delete_outline,
        color: AppColors.danger,
        title: 'ສະສາງຊັບສິນ',
        date: asset.updated ?? '-',
        actor: AssetDisplay.createdBy(asset),
        note: asset.condition,
      ));
    case AssetStatus.active:
      events.add(TimelineEvent(
        icon: Icons.inventory_2_outlined,
        color: AppColors.statusInUse,
        title: 'ພ້ອມມອບໝາຍ',
        date: asset.updated ?? asset.buyDate ?? '-',
        actor: AssetDisplay.createdBy(asset),
        note: 'ເກັບຮັກສາຢູ່ ${asset.location}',
      ));
    default:
      break;
  }

  return events;
}

/// A vertical lifecycle timeline. Shows the first [_collapsedCount] events with
/// a "see all / collapse" toggle when there are more.
class AssetTimeline extends StatefulWidget {
  const AssetTimeline({super.key, required this.events});

  final List<TimelineEvent> events;

  @override
  State<AssetTimeline> createState() => _AssetTimelineState();
}

class _AssetTimelineState extends State<AssetTimeline> {
  static const int _collapsedCount = 3;
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final all = widget.events;
    final canToggle = all.length > _collapsedCount;
    final visible =
        _expanded || !canToggle ? all : all.sublist(0, _collapsedCount);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < visible.length; i++)
          _TimelineTile(
            event: visible[i],
            isLast: i == visible.length - 1,
          ),
        if (canToggle) ...[
          const SizedBox(height: AppSpacing.xs),
          Center(
            child: TextButton.icon(
              onPressed: () => setState(() => _expanded = !_expanded),
              icon: Icon(
                _expanded ? Icons.expand_less : Icons.expand_more,
                size: 18,
              ),
              label: Text(_expanded ? AppStrings.collapse : AppStrings.seeAll),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primaryLight,
                textStyle: AppTextStyles.label,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _TimelineTile extends StatelessWidget {
  const _TimelineTile({required this.event, required this.isLast});

  final TimelineEvent event;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Dot + connecting line.
          Column(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: event.color.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(event.icon, size: 18, color: event.color),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: AppColors.border,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                  ),
                ),
            ],
          ),
          const SizedBox(width: AppSpacing.md),
          // Event content.
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(event.title,
                      style: AppTextStyles.bodyStrong
                          .copyWith(color: event.color)),
                  const SizedBox(height: 2),
                  Text(
                    [
                      event.date,
                      if (event.time != null && event.time!.isNotEmpty)
                        event.time,
                    ].join(' · '),
                    style: AppTextStyles.caption,
                  ),
                  if (event.actor != null && event.actor!.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.person_outline,
                            size: 13, color: AppColors.textTertiary),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(event.actor!,
                              style: AppTextStyles.bodySmall),
                        ),
                      ],
                    ),
                  ],
                  if (event.note != null && event.note!.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(event.note!, style: AppTextStyles.bodySmall),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
