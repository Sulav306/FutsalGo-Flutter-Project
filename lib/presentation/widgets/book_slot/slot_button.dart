import 'package:flutter/material.dart';
import '../../../data/models/slot_model.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';

/// One tappable time button in the Available Slots grid.
class SlotButton extends StatelessWidget {
  const SlotButton({
    super.key,
    required this.slot,
    required this.isSelected,
    required this.onTap,
  });

  final SlotModel slot;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final booked = slot.status == SlotStatus.booked;

    Color bg;
    Color border;
    Color text;

    if (booked) {
      bg = AppColors.slotBooked;
      border = AppColors.slotBooked;
      text = AppColors.slotBookedText;
    } else if (isSelected) {
      bg = AppColors.slotSelected;
      border = AppColors.slotSelected;
      text = AppColors.textOnPrimary;
    } else {
      bg = AppColors.slotAvailable;
      border = AppColors.slotAvailableBorder;
      text = AppColors.primary;
    }

    return InkWell(
      onTap: booked ? null : onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: Container(
        alignment: Alignment.center,
        height: 44,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(color: border),
        ),
        child: Text(
          slot.time,
          style: AppTextStyles.bodyMedium.copyWith(
            color: text,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
