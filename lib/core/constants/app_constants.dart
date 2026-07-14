class AppConstants {
  AppConstants._();

  static const String appName = 'FutsalGo';
  static const String appTagline = 'PRECISION PLAY';

  // Simulated network delay for the mock repositories, so loading
  // states are actually visible instead of flashing instantly.
  static const Duration mockNetworkDelay = Duration(milliseconds: 700);

  static const Duration splashDuration = Duration(seconds: 2);
}
