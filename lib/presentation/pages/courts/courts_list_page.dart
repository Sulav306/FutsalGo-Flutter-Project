import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/explore_provider.dart';
import '../../widgets/common/futsalgo_app_bar.dart';
import '../../widgets/common/loading_view.dart';
import '../../widgets/common/empty_view.dart';
import '../../widgets/common/error_view.dart';
import '../../widgets/explore/court_card.dart';
import '../book_slot/book_slot_page.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/responsive.dart';

/// Full "Courts" tab: every court in a grid that reflows from 1
/// column on mobile to 3 on desktop.
class CourtsListPage extends StatefulWidget {
  const CourtsListPage({super.key});

  @override
  State<CourtsListPage> createState() => _CourtsListPageState();
}

class _CourtsListPageState extends State<CourtsListPage> {
  late final ExploreProvider _provider;

  @override
  void initState() {
    super.initState();
    _provider = ExploreProvider();
    _provider.loadCourts();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _provider,
      child: Scaffold(
        appBar: const FutsalGoAppBar(title: 'All Courts'),
        body: Consumer<ExploreProvider>(
          builder: (context, provider, _) {
            final state = provider.state;

            if (state.isLoading) return const LoadingView();
            if (state.isError) {
              return ErrorView(message: state.errorMessage!, onRetry: provider.loadCourts);
            }
            if (state.isEmpty) {
              return const EmptyView(
                title: 'No courts available',
                subtitle: 'Check back later for new venues.',
              );
            }

            final courts = state.data!;
            final columns = Responsive.gridColumns(context);

            return RefreshIndicator(
              onRefresh: provider.loadCourts,
              child: ResponsiveScaffoldBody(
                child: GridView.builder(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  itemCount: courts.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    mainAxisSpacing: AppSpacing.md,
                    crossAxisSpacing: AppSpacing.md,
                    childAspectRatio: columns == 1 ? 1.1 : 0.8,
                  ),
                  itemBuilder: (context, i) => CourtCard(
                    court: courts[i],
                    width: double.infinity,
                    onBookNow: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => BookSlotPage(court: courts[i])),
                    ),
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
