import 'package:flutter/foundation.dart';

/// Tracks which bottom-nav tab (Explore / Bookings / Courts / Admin)
/// is active in [MainNavigationShell].
class NavigationProvider extends ChangeNotifier {
  int _index = 0;
  int get index => _index;

  void setIndex(int value) {
    if (_index == value) return;
    _index = value;
    notifyListeners();
  }
}
