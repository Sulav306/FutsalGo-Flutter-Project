import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/explore_provider.dart';
import '../../providers/navigation_provider.dart';
import '../../widgets/common/futsalgo_app_bar.dart';
import '../../widgets/common/loading_view.dart';
import '../../widgets/common/empty_view.dart';
import '../../widgets/common/error_view.dart';
import '../../widgets/explore/court_card.dart';
import '../../widgets/explore/quick_booking_card.dart';
import '../book_slot/book_slot_page.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/responsive.dart';
import '../../../data/models/court_model.dart';

/// "Browse Courts" home tab. Shows a greeting + stats, a horizontal
/// court carousel, a quick-booking grid, and a search box.
class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  late final ExploreProvider _provider;
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _provider = ExploreProvider();
    _provider.loadCourts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openBookSlot(CourtModel court) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => BookSlotPage(court: court)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _provider,
      child: Scaffold(
        appBar: const FutsalGoAppBar(),
        body: RefreshIndicator(
          color: AppColors.primary,
          onRefresh: _provider.loadCourts,
          child: ResponsiveScaffoldBody(
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Consumer<ExploreProvider>(
                    builder: (context, provider, _) {
                      return TextField(
                        controller: _searchController,
                        onChanged: provider.search,
                        style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textPrimary),
                        decoration: const InputDecoration(
                          hintText: 'Search courts by name or location...',
                          prefixIcon: Icon(Icons.search, color: AppColors.textMuted),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _GreetingCard(),
                  const SizedBox(height: AppSpacing.xxl),
                  _SectionHeader(title: 'BROWSE COURTS', onViewAll: () {
                    Provider.of<NavigationProvider>(context, listen: false).setIndex(2);
                  }),
                  const SizedBox(height: AppSpacing.md),
                  _CourtsSection(onBookNow: _openBookSlot),
                  const SizedBox(height: AppSpacing.xxl),
                  const Text('QUICK BOOKING', style: AppTextStyles.label),
                  const SizedBox(height: AppSpacing.md),
                  const _QuickBookingGrid(),
                  const SizedBox(height: AppSpacing.xxl),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GreetingCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('HELLO, STRIKER', style: AppTextStyles.h2),
          const SizedBox(height: 2),
          Text('Ready for your next match?', style: AppTextStyles.bodyMedium),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(child: _StatBox(value: '12', label: 'MATCHES')),
              const SizedBox(width: AppSpacing.md),
              Expanded(child: _StatBox(value: '84%', label: 'WIN RATE')),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  const _StatBox({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      ),
      child: Column(
        children: [
          Text(value, style: AppTextStyles.statNumber),
          const SizedBox(height: 2),
          Text(label, style: AppTextStyles.caption),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.onViewAll});
  final String title;
  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyles.label),
        if (onViewAll != null)
          TextButton(
            onPressed: onViewAll,
            child: const Text('VIEW ALL', style: TextStyle(color: AppColors.primary)),
          ),
      ],
    );
  }
}

class _CourtsSection extends StatelessWidget {
  const _CourtsSection({required this.onBookNow});
  final void Function(CourtModel) onBookNow;

  @override
  Widget build(BuildContext context) {
    return Consumer<ExploreProvider>(
      builder: (context, provider, _) {
        final state = provider.state;

        if (state.isLoading) {
          return const SizedBox(height: 220, child: LoadingView());
        }
        if (state.isError) {
          return SizedBox(
            height: 220,
            child: ErrorView(message: state.errorMessage!, onRetry: provider.loadCourts),
          );
        }
        if (state.isEmpty) {
          return const SizedBox(
            height: 220,
            child: EmptyView(title: 'No courts found', subtitle: 'Try a different search.'),
          );
        }

        final courts = state.data!;
        return SizedBox(
          height: 300,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: courts.length,
            separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.md),
            itemBuilder: (context, i) => CourtCard(
              court: courts[i],
              onBookNow: () => onBookNow(courts[i]),
            ),
          ),
        );
      },
    );
  }
}

class _QuickBookingGrid extends StatelessWidget {
  const _QuickBookingGrid();

  @override
  Widget build(BuildContext context) {
    final columns = Responsive.value(context, mobile: 2, tablet: 3, desktop: 4);
    final items = const [
      (label: 'TONIGHT', time: '20:00 - 21:00', tag: '3 slots left', highlighted: true),
      (label: 'TOMORROW', time: '18:00 - 19:00', tag: 'Popular choice', highlighted: false),
      (label: 'WEDNESDAY', time: '21:00 - 22:00', tag: 'Midnight match', highlighted: false),
      (label: 'THURSDAY', time: '19:30 - 20:30', tag: 'Prime time', highlighted: false),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisSpacing: AppSpacing.md,
        crossAxisSpacing: AppSpacing.md,
        childAspectRatio: 1.5,
      ),
      itemBuilder: (context, i) {
        final item = items[i];
        return QuickBookingCard(
          label: item.label,
          timeRange: item.time,
          tag: item.tag,
          highlighted: item.highlighted,
          onTap: () {},
        );
      },
    );
  }
}
