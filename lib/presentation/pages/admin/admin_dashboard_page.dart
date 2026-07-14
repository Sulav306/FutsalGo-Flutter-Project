import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/admin_provider.dart';
import '../../widgets/common/futsalgo_app_bar.dart';
import '../../widgets/common/loading_view.dart';
import '../../widgets/common/error_view.dart';
import '../../widgets/admin/stat_card.dart';
import '../../widgets/admin/schedule_table.dart';
import '../../widgets/admin/upcoming_match_tile.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/responsive.dart';

/// Facility-operator dashboard: today's stats, the daily schedule
/// grid, upcoming matches, and quick admin actions.
class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {
  late final AdminProvider _provider;

  @override
  void initState() {
    super.initState();
    _provider = AdminProvider();
    _provider.load();
  }

  Future<void> _pickScheduleDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _provider.scheduleDate,
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 60)),
    );
    if (picked != null) _provider.changeScheduleDate(picked);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _provider,
      child: Scaffold(
        appBar: const FutsalGoAppBar(title: 'Admin Panel'),
        body: Consumer<AdminProvider>(
          builder: (context, provider, _) {
            final state = provider.state;

            if (state.isLoading) return const LoadingView();
            if (state.isError) {
              return ErrorView(message: state.errorMessage!, onRetry: provider.load);
            }

            final data = state.data!;
            final statColumns = Responsive.value(context, mobile: 2, tablet: 4, desktop: 4);

            return RefreshIndicator(
              color: AppColors.primary,
              onRefresh: provider.load,
              child: ResponsiveScaffoldBody(
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GridView.count(
                        crossAxisCount: statColumns,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: AppSpacing.md,
                        crossAxisSpacing: AppSpacing.md,
                        childAspectRatio: 1.7,
                        children: [
                          StatCard(
                            label: "Today's Bookings",
                            value: '${data.stats.todaysBookings}',
                            trailingBadge: '+${data.stats.todaysBookingsGrowthPercent.toStringAsFixed(0)}%',
                            accentColor: AppColors.primary,
                          ),
                          StatCard(
                            label: 'Revenue',
                            value: '\$${data.stats.revenue.toStringAsFixed(0)}',
                            accentColor: AppColors.warning,
                          ),
                          StatCard(
                            label: 'Active Courts',
                            value: '${data.stats.activeCourts}/${data.stats.totalCourts}',
                            accentColor: AppColors.info,
                          ),
                          StatCard(
                            label: 'Cancellations',
                            value: '${data.stats.cancellations}',
                            accentColor: AppColors.danger,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xxl),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Daily Schedule', style: AppTextStyles.h2),
                          TextButton.icon(
                            onPressed: _pickScheduleDate,
                            icon: const Icon(Icons.calendar_today, size: 16, color: AppColors.primary),
                            label: const Text('Change Date', style: TextStyle(color: AppColors.primary)),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      ScheduleTable(rows: data.schedule),
                      const SizedBox(height: AppSpacing.xxl),
                      const Text('Upcoming Matches', style: AppTextStyles.h2),
                      const SizedBox(height: AppSpacing.md),
                      ...data.matches.map(
                            (m) => UpcomingMatchTile(match: m, onEdit: () {}, onDelete: () {}),
                      ),
                      const SizedBox(height: AppSpacing.xxl),
                      const Text('Admin Actions', style: AppTextStyles.h2),
                      const SizedBox(height: AppSpacing.md),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.add_circle_outline),
                          label: const Text('Manual Booking'),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.block),
                          label: const Text('Block Slot'),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.textPrimary,
                            side: const BorderSide(color: AppColors.border),
                          ),
                          onPressed: () {},
                          icon: const Icon(Icons.download_outlined),
                          label: const Text('Export Report'),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceElevated,
                          borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.circle, size: 8, color: AppColors.success),
                            SizedBox(width: 8),
                            Text('LIVE FACILITY STATUS: OPERATIONAL', style: AppTextStyles.label),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
