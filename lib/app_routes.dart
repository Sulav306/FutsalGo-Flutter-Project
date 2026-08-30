import 'package:flutter/widgets.dart';

import 'matchmaking_screen.dart';

/// Named routes used in the app.
const String matchmakingRoute = '/matchmaking';

/// Returns a map of routes related to matchmaking.
///
/// Usage in main.dart (example):
///
/// import 'app_routes.dart';
///
/// MaterialApp(
///   // existing properties...
///   routes: {
///     // existing routes
///     ...matchmakingRoutes(),
///   },
/// )
Map<String, WidgetBuilder> matchmakingRoutes() {
  return {
    matchmakingRoute: (_) => const MatchmakingScreen(),
  };
}
