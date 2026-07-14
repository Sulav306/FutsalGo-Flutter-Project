import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../data/models/slot_model.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';

/// The horizontal "OCT 24 THU" date chip strip.
class DateSelector extends StatelessWidget {
  const DateSelector({
    super.key,
    required this.dates,
    required this.onSelected,
  });

  final List<DateOption> dates;
  final ValueChanged<DateTime> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 76,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: dates.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, i) {
          final option = dates[i];
          final selected = option.isSelected;
          return InkWell(
            onTap: () => onSelected(option.date),
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            child: Container(
              width: 64,
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
              decoration: BoxDecoration(
                color: selected ? AppColors.primary : AppColors.card,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                border: Border.all(
                  color: selected ? AppColors.primary : AppColors.border,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    DateFormat('MMM').format(option.date).toUpperCase(),
                    style: AppTextStyles.caption.copyWith(
                      color: selected ? AppColors.textOnPrimary : AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    DateFormat('d').format(option.date),
                    style: AppTextStyles.h3.copyWith(
                      color: selected ? AppColors.textOnPrimary : AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    DateFormat('EEE').format(option.date).toUpperCase(),
                    style: AppTextStyles.caption.copyWith(
                      color: selected ? AppColors.textOnPrimary : AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
