import 'package:flutter/material.dart';

/// Breakpoints and helpers for building layouts that adapt from
/// phones up to desktop/web.
///
/// Usage:
/// ```dart
/// if (Responsive.isDesktop(context)) { ... }
/// final columns = Responsive.value(context, mobile: 1, tablet: 2, desktop: 3);
/// ```
class Responsive {
  Responsive._();

  static const double mobileMax = 600;
  static const double tabletMax = 1024;

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < mobileMax;

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= mobileMax && width < tabletMax;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= tabletMax;

  /// Returns a different value depending on the current breakpoint.
  static T value<T>(
      BuildContext context, {
        required T mobile,
        T? tablet,
        T? desktop,
      }) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= tabletMax) return desktop ?? tablet ?? mobile;
    if (width >= mobileMax) return tablet ?? mobile;
    return mobile;
  }

  /// Caps content width on large screens and centers it, so the phone
  /// design doesn't stretch edge-to-edge on desktop/web.
  static double maxContentWidth(BuildContext context) {
    return value(context, mobile: double.infinity, tablet: 700, desktop: 480);
  }

  /// Number of grid columns for card grids (courts, bookings, etc).
  static int gridColumns(BuildContext context) {
    return value(context, mobile: 1, tablet: 2, desktop: 3);
  }
}

/// Wraps page content, constrains its width on large screens, and
/// centers it -- keeping the mobile-first Figma layout intact while
/// still looking intentional on tablet/desktop/web.
class ResponsiveScaffoldBody extends StatelessWidget {
  const ResponsiveScaffoldBody({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final maxWidth = Responsive.maxContentWidth(context);
    if (maxWidth == double.infinity) return child;

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
