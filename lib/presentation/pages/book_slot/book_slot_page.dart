import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/book_slot_provider.dart';
import '../../widgets/common/futsalgo_app_bar.dart';
import '../../widgets/common/loading_view.dart';
import '../../widgets/common/empty_view.dart';
import '../../widgets/common/error_view.dart';
import '../../widgets/book_slot/date_selector.dart';
import '../../widgets/book_slot/slot_button.dart';
import '../../widgets/book_slot/slot_legend.dart';
import '../../widgets/book_slot/feature_card.dart';
import '../../../data/models/court_model.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/responsive.dart';

/// Full slot-booking flow for a single court: pick a date, pick one
/// or more time slots, review price, confirm.
class BookSlotPage extends StatefulWidget {
  const BookSlotPage({super.key, this.court});

  final CourtModel? court;

  @override
  State<BookSlotPage> createState() => _BookSlotPageState();
}

class _BookSlotPageState extends State<BookSlotPage> {
  late final BookSlotProvider _provider;

  @override
  void initState() {
    super.initState();
    _provider = BookSlotProvider(court: widget.court);
    _provider.init();
  }

  Future<void> _confirm() async {
    final ok = await _provider.confirmBooking();
    if (!mounted) return;
    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Booking confirmed! Check My Bookings for your entry pass.'),
          backgroundColor: AppColors.primaryDark,
        ),
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final court = widget.court;
    return ChangeNotifierProvider.value(
      value: _provider,
      child: Scaffold(
        appBar: FutsalGoAppBar(title: court?.name ?? 'Book a Slot', showBackButton: true),
        body: ResponsiveScaffoldBody(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (court != null) _CourtHeader(court: court),
                      const SizedBox(height: AppSpacing.xxl),
                      const Text('SELECT DATE', style: AppTextStyles.label),
                      const SizedBox(height: AppSpacing.md),
                      Consumer<BookSlotProvider>(
                        builder: (context, provider, _) => DateSelector(
                          dates: provider.dates,
                          onSelected: provider.loadSlots,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xxl),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text('AVAILABLE SLOTS', style: AppTextStyles.label),
                          SlotLegend(),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      _SlotsGrid(),
                      const SizedBox(height: AppSpacing.xxl),
                      if (court != null && court.features.isNotEmpty) ...[
                        const Text('COURT FEATURES', style: AppTextStyles.label),
                        const SizedBox(height: AppSpacing.md),
                        ...court.features.map(
                              (f) => Padding(
                            padding: const EdgeInsets.only(bottom: AppSpacing.md),
                            child: FeatureCard(feature: f),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              _BookingBar(onConfirm: _confirm),
            ],
          ),
        ),
      ),
    );
  }
}

class _CourtHeader extends StatelessWidget {
  const _CourtHeader({required this.court});
  final CourtModel court;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: Stack(
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Container(
              color: AppColors.surfaceElevated,
              child: const Center(
                child: Icon(Icons.sports_soccer, size: 40, color: AppColors.textMuted),
              ),
            ),
          ),
          Positioned(
            left: AppSpacing.md,
            bottom: AppSpacing.md,
            right: AppSpacing.md,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.circle, size: 8, color: AppColors.primary),
                    SizedBox(width: 6),
                    Text('LIVE AVAILABILITY',
                        style: TextStyle(
                            fontFamily: AppTextStyles.body,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(court.name, style: AppTextStyles.h1),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.place_outlined, size: 14, color: AppColors.textSecondary),
                    const SizedBox(width: 4),
                    Text(court.location, style: AppTextStyles.bodyMedium),
                    const SizedBox(width: 12),
                    const Icon(Icons.star, size: 14, color: AppColors.warning),
                    const SizedBox(width: 4),
                    Text('${court.rating} (${court.reviewCount} reviews)',
                        style: AppTextStyles.bodyMedium),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SlotsGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<BookSlotProvider>(
      builder: (context, provider, _) {
        final state = provider.slotsState;

        if (state.isLoading) return const SizedBox(height: 200, child: LoadingView());
        if (state.isError) {
          return SizedBox(
            height: 200,
            child: ErrorView(
              message: state.errorMessage!,
              onRetry: () => provider.loadSlots(DateTime.now()),
            ),
          );
        }
        if (state.isEmpty) {
          return const SizedBox(
            height: 200,
            child: EmptyView(
              title: 'No slots today',
              subtitle: 'This court has no available times for the selected date.',
            ),
          );
        }

        final slots = state.data!;
        final columns = Responsive.value(context, mobile: 3, tablet: 4, desktop: 5);

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: slots.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisSpacing: AppSpacing.sm,
            crossAxisSpacing: AppSpacing.sm,
            childAspectRatio: 1.8,
          ),
          itemBuilder: (context, i) {
            final slot = slots[i];
            return SlotButton(
              slot: slot,
              isSelected: provider.selectedTimes.contains(slot.time),
              onTap: () => provider.toggleSlot(slot),
            );
          },
        );
      },
    );
  }
}

class _BookingBar extends StatelessWidget {
  const _BookingBar({required this.onConfirm});

  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return Consumer<BookSlotProvider>(
      builder: (context, provider, _) {
        final count = provider.selectedTimes.length;

        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          decoration: const BoxDecoration(
            color: AppColors.surface,
            border: Border(top: BorderSide(color: AppColors.border)),
          ),
          child: SafeArea(
            top: false,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('$count SLOT${count == 1 ? '' : 'S'} SELECTED',
                          style: AppTextStyles.bodySmall),
                      Text('\$${provider.total.toStringAsFixed(2)}',
                          style: AppTextStyles.price),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: count == 0 || provider.isBooking ? null : onConfirm,
                  child: provider.isBooking
                      ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.textOnPrimary,
                    ),
                  )
                      : const Text('Book Now'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
