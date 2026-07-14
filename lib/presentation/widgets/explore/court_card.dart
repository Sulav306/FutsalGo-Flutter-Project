import 'package:flutter/material.dart';
import '../../../data/models/court_model.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';

/// Card used on the Explore page's "Browse Courts" carousel and on
/// the full Courts listing grid.
class CourtCard extends StatelessWidget {
  const CourtCard({
    super.key,
    required this.court,
    required this.onBookNow,
    this.width = 220,
  });

  final CourtModel court;
  final VoidCallback onBookNow;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              AspectRatio(
                aspectRatio: 16 / 10,
                child: Container(
                  color: AppColors.surfaceElevated,
                  child: const Center(
                    child: Icon(Icons.sports_soccer, color: AppColors.textMuted, size: 32),
                  ),
                ),
              ),
              if (court.isLive)
                Positioned(
                  top: AppSpacing.sm,
                  left: AppSpacing.sm,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.danger,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    ),
                    child: const Text('LIVE',
                        style: TextStyle(
                            fontFamily: AppTextStyles.body,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Colors.white)),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(court.name,
                          style: AppTextStyles.h3, overflow: TextOverflow.ellipsis),
                    ),
                    Text('\$${court.pricePerHour.toStringAsFixed(0)}/hr',
                        style: AppTextStyles.price.copyWith(fontSize: 15)),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Row(
                  children: [
                    const Icon(Icons.groups, size: 14, color: AppColors.textMuted),
                    const SizedBox(width: 4),
                    Text(court.courtSize, style: AppTextStyles.bodySmall),
                    const SizedBox(width: AppSpacing.sm),
                    const Icon(Icons.place_outlined, size: 14, color: AppColors.textMuted),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(court.location,
                          style: AppTextStyles.bodySmall, overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: onBookNow,
                    child: const Text('BOOK NOW'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
