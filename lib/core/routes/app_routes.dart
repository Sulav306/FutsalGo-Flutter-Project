import 'package:flutter/material.dart';
import '../../presentation/pages/splash/splash_page.dart';
import '../../presentation/pages/book_slot/book_slot_page.dart';
import '../../presentation/pages/my_bookings/my_bookings_page.dart';
import '../../presentation/pages/admin/admin_dashboard_page.dart';
import '../../presentation/widgets/common/main_navigation_shell.dart';
import '../../data/models/court_model.dart';

/// Central place for route names + the generator that maps them to
/// pages. Using named routes (instead of scattering
/// `Navigator.push(MaterialPageRoute(...))` calls) keeps navigation
/// testable and easy to change.
class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String home = '/home';
  static const String bookSlot = '/book-slot';
  static const String myBookings = '/my-bookings';
  static const String admin = '/admin';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _fade(const SplashPage());
      case home:
        return _fade(const MainNavigationShell());
      case bookSlot:
        final court = settings.arguments as CourtModel?;
        return _fade(BookSlotPage(court: court));
      case myBookings:
        return _fade(const MyBookingsPage());
      case admin:
        return _fade(const AdminDashboardPage());
      default:
        return _fade(
          Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }

  static Route<dynamic> _fade(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 250),
    );
  }
}
