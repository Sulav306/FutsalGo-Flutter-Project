import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/navigation_provider.dart';
import '../../pages/explore/explore_page.dart';
import '../../pages/my_bookings/my_bookings_page.dart';
import '../../pages/admin/admin_dashboard_page.dart';
import '../../pages/courts/courts_list_page.dart';
import '../../pages/notifications_page.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive.dart';

/// Hosts the 4 top-level destinations (Explore, Bookings, Courts,
/// Admin) behind a single bottom navigation bar on phones, and a
/// [NavigationRail] on tablet/desktop/web -- same pages, layout
/// adapts to available width.
class MainNavigationShell extends StatelessWidget {
  const MainNavigationShell({super.key});

  static const _pages = [
    ExplorePage(),
    MyBookingsPage(),
    CourtsListPage(),
    AdminDashboardPage(),
    NotificationsPage(),
  ];

  static const _destinations = [
    (icon: Icons.explore_outlined, selectedIcon: Icons.explore, label: 'Explore'),
    (icon: Icons.calendar_today_outlined, selectedIcon: Icons.calendar_today, label: 'Bookings'),
    (icon: Icons.grid_view_outlined, selectedIcon: Icons.grid_view, label: 'Courts'),
    (icon: Icons.dashboard_outlined, selectedIcon: Icons.dashboard, label: 'Admin'),
    (icon: Icons.notifications_outlined, selectedIcon: Icons.notifications, label: 'Notifications'),
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<NavigationProvider>(
      builder: (context, nav, _) {
        final isWide = Responsive.isTablet(context) || Responsive.isDesktop(context);

        if (isWide) {
          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  backgroundColor: AppColors.surface,
                  selectedIndex: nav.index,
                  onDestinationSelected: nav.setIndex,
                  labelType: NavigationRailLabelType.all,
                  useIndicator: true,
                  indicatorColor: AppColors.primarySoft,
                  selectedIconTheme: const IconThemeData(color: AppColors.primary),
                  selectedLabelTextStyle: const TextStyle(color: AppColors.primary),
                  unselectedIconTheme: const IconThemeData(color: AppColors.textMuted),
                  unselectedLabelTextStyle: const TextStyle(color: AppColors.textMuted),
                  destinations: _destinations
                      .map((d) => NavigationRailDestination(
                    icon: Icon(d.icon),
                    selectedIcon: Icon(d.selectedIcon),
                    label: Text(d.label),
                  ))
                      .toList(),
                ),
                const VerticalDivider(width: 1, color: AppColors.border),
                Expanded(child: IndexedStack(index: nav.index, children: _pages)),
              ],
            ),
          );
        }

        return Scaffold(
          body: IndexedStack(index: nav.index, children: _pages),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: nav.index,
            onTap: nav.setIndex,
            items: _destinations
                .map((d) => BottomNavigationBarItem(
              icon: Icon(d.icon),
              activeIcon: Icon(d.selectedIcon),
              label: d.label,
            ))
                .toList(),
          ),
        );
      },
    );
  }
}
