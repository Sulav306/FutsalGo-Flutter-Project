import 'package:flutter/foundation.dart';
import '../../data/models/booking_model.dart';
import '../../data/repositories/booking_repository.dart';
import '../../core/utils/view_state.dart';

enum BookingsTab { upcoming, past }

class BookingsProvider extends ChangeNotifier {
  BookingsProvider({BookingRepository? repository})
      : _repository = repository ?? BookingRepository();

  final BookingRepository _repository;

  BookingsTab _tab = BookingsTab.upcoming;
  BookingsTab get tab => _tab;

  ViewState<List<BookingModel>> _upcomingState = const ViewState.loading();
  ViewState<List<BookingModel>> _pastState = const ViewState.loading();

  ViewState<List<BookingModel>> get currentState =>
      _tab == BookingsTab.upcoming ? _upcomingState : _pastState;

  void setTab(BookingsTab tab) {
    _tab = tab;
    notifyListeners();
  }

  Future<void> loadAll() async {
    _upcomingState = const ViewState.loading();
    _pastState = const ViewState.loading();
    notifyListeners();

    try {
      final upcoming = await _repository.getUpcomingBookings();
      _upcomingState = upcoming.isEmpty
          ? const ViewState.empty()
          : ViewState.success(upcoming);
    } catch (e) {
      _upcomingState = const ViewState.error('Could not load your bookings.');
    }

    try {
      final past = await _repository.getPastBookings();
      _pastState =
      past.isEmpty ? const ViewState.empty() : ViewState.success(past);
    } catch (e) {
      _pastState = const ViewState.error('Could not load your match history.');
    }

    notifyListeners();
  }

  Future<void> cancelBooking(String id) async {
    await _repository.cancelBooking(id);
    final current = _upcomingState.data;
    if (current != null) {
      final updated = current.where((b) => b.id != id).toList();
      _upcomingState = updated.isEmpty
          ? const ViewState.empty()
          : ViewState.success(updated);
      notifyListeners();
    }
  }
}
