import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../data/models/booking_model.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';

/// Card used in the "Upcoming" tab of My Bookings, and (in a
/// simplified read-only form) for past matches.
class BookingCard extends StatelessWidget {
  const BookingCard({
    super.key,
    required this.booking,
    this.onCancel,
    this.onViewPass,
  });

  final BookingModel booking;
  final VoidCallback? onCancel;
  final VoidCallback? onViewPass;

  Color get _statusColor {
    switch (booking.status) {
      case BookingStatus.confirmed:
        return AppColors.success;
      case BookingStatus.pending:
        return AppColors.pending;
      case BookingStatus.completed:
        return AppColors.info;
      case BookingStatus.cancelled:
        return AppColors.danger;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isPast = booking.status == BookingStatus.completed ||
        booking.status == BookingStatus.cancelled;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.lg),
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
                aspectRatio: isPast ? 21 / 6 : 16 / 8,
                child: Container(
                  color: AppColors.surfaceElevated,
                  child: Center(
                    child: Icon(
                      isPast ? Icons.history : Icons.sports_soccer,
                      color: AppColors.textMuted,
                      size: 28,
                    ),
                  ),
                ),
              ),
              if (!isPast)
                Positioned(
                  top: AppSpacing.sm,
                  right: AppSpacing.sm,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: _statusColor,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    ),
                    child: Text(booking.statusLabel,
                        style: const TextStyle(
                            fontFamily: AppTextStyles.body,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Colors.black)),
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
                      child: Text(booking.courtName,
                          style: AppTextStyles.h3, overflow: TextOverflow.ellipsis),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('\$${booking.price.toStringAsFixed(0)}.00',
                            style: AppTextStyles.price.copyWith(fontSize: 16)),
                        Text(
                          booking.status == BookingStatus.pending ? 'Processing' : 'Paid',
                          style: AppTextStyles.bodySmall,
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    const Icon(Icons.place_outlined, size: 14, color: AppColors.textMuted),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(booking.location,
                          style: AppTextStyles.bodySmall, overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                if (!isPast) ...[
                  Row(
                    children: [
                      Expanded(
                        child: _InfoChip(
                          icon: Icons.calendar_today,
                          label: 'DATE',
                          value: DateFormat('MMM d, yyyy').format(booking.date),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: _InfoChip(
                          icon: Icons.access_time,
                          label: 'TIME',
                          value: booking.timeRange,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      if (booking.status == BookingStatus.confirmed) ...[
                        Expanded(
                          flex: 2,
                          child: ElevatedButton.icon(
                            onPressed: onViewPass,
                            icon: const Icon(Icons.qr_code, size: 18),
                            label: const Text('View Entry Pass'),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: onCancel,
                            child: const Text('Cancel'),
                          ),
                        ),
                      ] else
                        Expanded(
                          child: OutlinedButton(
                            onPressed: onCancel,
                            child: const Text('Cancel Booking'),
                          ),
                        ),
                    ],
                  ),
                ] else ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${DateFormat('MMM dd').format(booking.date).toUpperCase()} • ${booking.statusLabel}',
                        style: AppTextStyles.bodySmall,
                      ),
                      if (booking.reviewRating != null)
                        Row(
                          children: [
                            const Icon(Icons.star, size: 14, color: AppColors.warning),
                            const SizedBox(width: 4),
                            Text('${booking.reviewRating}', style: AppTextStyles.bodySmall),
                          ],
                        )
                      else
                        Text('Reviewed', style: AppTextStyles.bodySmall.copyWith(color: AppColors.primary)),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label, required this.value});
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.primary),
          const SizedBox(width: AppSpacing.sm),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: AppTextStyles.caption),
              Text(value, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textPrimary)),
            ],
          ),
        ],
      ),
    );
  }
}
