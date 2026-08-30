import 'package:flutter/material.dart';
import 'app_routes.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/routes/app_routes.dart';
import 'core/constants/app_constants.dart';
import 'presentation/providers/navigation_provider.dart';

void main() {
  runApp(const FutsalGoApp());
}

class FutsalGoApp extends StatelessWidget {
  const FutsalGoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // App-shell-scoped state (bottom nav / rail selection).
        // Page-scoped providers (Explore, BookSlot, Bookings, Admin)
        // are created locally inside each page so their lifecycle
        // matches the page's, instead of leaking app-wide.
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
      ],
      child: MaterialApp(
      routes: {...matchmakingRoutes()}, 
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.dark,
        initialRoute: AppRoutes.splash,
        onGenerateRoute: AppRoutes.onGenerateRoute,
      ),
    );
  }
}
