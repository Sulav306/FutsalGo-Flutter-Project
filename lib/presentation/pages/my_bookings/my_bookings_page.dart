import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/bookings_provider.dart';
import '../../widgets/common/futsalgo_app_bar.dart';
import '../../widgets/common/loading_view.dart';
import '../../widgets/common/empty_view.dart';
import '../../widgets/common/error_view.dart';
import '../../widgets/bookings/booking_card.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/responsive.dart';

/// "Your Arena" page: upcoming vs past bookings with cancel/entry
/// pass actions.
class MyBookingsPage extends StatefulWidget {
  const MyBookingsPage({super.key});

  @override
  State<MyBookingsPage> createState() => _MyBookingsPageState();
}

class _MyBookingsPageState extends State<MyBookingsPage> {
  late final BookingsProvider _provider;

  @override
  void initState() {
    super.initState();
    _provider = BookingsProvider();
    _provider.loadAll();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _provider,
      child: Scaffold(
        appBar: const FutsalGoAppBar(),
        body: ResponsiveScaffoldBody(
          child: RefreshIndicator(
            color: AppColors.primary,
            onRefresh: _provider.loadAll,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('YOUR ARENA', style: AppTextStyles.h1),
                  const SizedBox(height: 4),
                  Text(
                    'Manage your upcoming matches and track your victory history.',
                    style: AppTextStyles.bodyMedium,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  const _BookingsTabBar(),
                  const SizedBox(height: AppSpacing.xl),
                  const _BookingsList(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BookingsTabBar extends StatelessWidget {
  const _BookingsTabBar();

  @override
  Widget build(BuildContext context) {
    return Consumer<BookingsProvider>(
      builder: (context, provider, _) {
        return Row(
          children: [
            Expanded(
              child: _TabButton(
                label: 'Upcoming',
                selected: provider.tab == BookingsTab.upcoming,
                onTap: () => provider.setTab(BookingsTab.upcoming),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _TabButton(
                label: 'Past History',
                selected: provider.tab == BookingsTab.past,
                onTap: () => provider.setTab(BookingsTab.past),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({required this.label, required this.selected, required this.onTap});
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? Colors.transparent : AppColors.card,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(color: selected ? AppColors.primary : AppColors.border),
        ),
        child: Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(
            color: selected ? AppColors.primary : AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _BookingsList extends StatelessWidget {
  const _BookingsList();

  @override
  Widget build(BuildContext context) {
    return Consumer<BookingsProvider>(
      builder: (context, provider, _) {
        final state = provider.currentState;

        if (state.isLoading) return const SizedBox(height: 240, child: LoadingView());
        if (state.isError) {
          return SizedBox(
            height: 240,
            child: ErrorView(message: state.errorMessage!, onRetry: provider.loadAll),
          );
        }
        if (state.isEmpty) {
          return SizedBox(
            height: 240,
            child: EmptyView(
              icon: Icons.event_busy,
              title: provider.tab == BookingsTab.upcoming
                  ? 'No upcoming matches'
                  : 'No match history yet',
              subtitle: provider.tab == BookingsTab.upcoming
                  ? 'Book a court to see it here.'
                  : 'Completed matches will show up here.',
            ),
          );
        }

        final bookings = state.data!;
        final columns = Responsive.gridColumns(context);

        if (columns == 1) {
          return Column(
            children: bookings
                .map((b) => BookingCard(
              booking: b,
              onCancel: () => provider.cancelBooking(b.id),
              onViewPass: () {},
            ))
                .toList(),
          );
        }

        // Tablet/desktop: lay bookings out in a responsive grid instead
        // of one long column.
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: bookings.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisSpacing: AppSpacing.md,
            crossAxisSpacing: AppSpacing.md,
            childAspectRatio: 0.85,
          ),
          itemBuilder: (context, i) => BookingCard(
            booking: bookings[i],
            onCancel: () => provider.cancelBooking(bookings[i].id),
            onViewPass: () {},
          ),
        );
      },
    );
  }
}
