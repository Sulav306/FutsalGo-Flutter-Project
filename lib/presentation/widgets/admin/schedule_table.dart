import 'package:flutter/material.dart';
import '../../../data/models/admin_model.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';

/// Renders the "Daily Schedule" table: a header row of court names,
/// then one row per time slot with a status pill for each court.
class ScheduleTable extends StatelessWidget {
  const ScheduleTable({super.key, required this.rows});

  final List<ScheduleRow> rows;

  @override
  Widget build(BuildContext context) {
    if (rows.isEmpty) return const SizedBox.shrink();

    final courtNames = rows.first.slots.map((s) => s.courtName).toList();

    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Container(
            color: AppColors.surfaceElevated,
            padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md, vertical: AppSpacing.sm),
            child: Row(
              children: [
                const Expanded(flex: 2, child: Text('TIME', style: AppTextStyles.caption)),
                ...courtNames.map(
                      (name) => Expanded(
                    flex: 3,
                    child: Text(name.toUpperCase(),
                        style: AppTextStyles.caption, textAlign: TextAlign.center),
                  ),
                ),
              ],
            ),
          ),
          ...rows.map((row) => _ScheduleRowWidget(row: row)),
        ],
      ),
    );
  }
}

class _ScheduleRowWidget extends StatelessWidget {
  const _ScheduleRowWidget({required this.row});
  final ScheduleRow row;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(row.timeRange, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textPrimary)),
          ),
          ...row.slots.map(
                (slot) => Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: _SlotPill(slot: slot),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SlotPill extends StatelessWidget {
  const _SlotPill({required this.slot});
  final ScheduleSlot slot;

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color text;
    String label;

    if (slot.isAvailable) {
      bg = AppColors.surfaceElevated;
      text = AppColors.textMuted;
      label = 'Available';
    } else if (slot.isCorporateLeague) {
      bg = AppColors.primarySoft;
      text = AppColors.primary;
      label = slot.bookedBy!;
    } else {
      bg = AppColors.primarySoft;
      text = AppColors.primary;
      label = slot.bookedBy!;
    }

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      ),
      child: Text(
        label,
        style: AppTextStyles.bodySmall.copyWith(color: text, fontWeight: FontWeight.w600),
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
      ),
    );
  }
}
