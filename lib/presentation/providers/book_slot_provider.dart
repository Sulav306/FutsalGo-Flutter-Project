import 'package:flutter/foundation.dart';
import '../../data/models/court_model.dart';
import '../../data/models/slot_model.dart';
import '../../data/repositories/slot_repository.dart';
import '../../core/utils/view_state.dart';

/// Drives the Book a Slot page: date chips, the slot grid, the
/// running total and the final "Book Now" action.
class BookSlotProvider extends ChangeNotifier {
  BookSlotProvider({SlotRepository? repository, required this.court})
      : _repository = repository ?? SlotRepository();

  final SlotRepository _repository;
  final CourtModel? court;

  ViewState<List<SlotModel>> _slotsState = const ViewState.loading();
  ViewState<List<SlotModel>> get slotsState => _slotsState;

  List<DateOption> _dates = [];
  List<DateOption> get dates => _dates;

  final Set<String> _selectedTimes = {};
  Set<String> get selectedTimes => _selectedTimes;

  DateTime? _selectedDate;
  bool _isBooking = false;
  bool get isBooking => _isBooking;

  Future<void> init() async {
    _dates = await _repository.getAvailableDates();
    _selectedDate = _dates.isNotEmpty ? _dates.first.date : DateTime.now();
    notifyListeners();
    await loadSlots(_selectedDate!);
  }

  Future<void> loadSlots(DateTime date) async {
    _selectedDate = date;
    _selectedTimes.clear();
    _dates = _dates
        .map((d) => d.copyWith(isSelected: _isSameDay(d.date, date)))
        .toList();
    _slotsState = const ViewState.loading();
    notifyListeners();

    try {
      final slots = await _repository.getSlotsForDate(date);
      _slotsState =
      slots.isEmpty ? const ViewState.empty() : ViewState.success(slots);
    } catch (e) {
      _slotsState = const ViewState.error('Could not load slots for this date.');
    }
    notifyListeners();
  }

  void toggleSlot(SlotModel slot) {
    if (slot.status == SlotStatus.booked) return;
    if (_selectedTimes.contains(slot.time)) {
      _selectedTimes.remove(slot.time);
    } else {
      _selectedTimes.add(slot.time);
    }
    notifyListeners();
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  double get pricePerHour => court?.pricePerHour ?? 40;
  double get total => pricePerHour * _selectedTimes.length;

  Future<bool> confirmBooking() async {
    if (_selectedTimes.isEmpty) return false;
    _isBooking = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 900));
    _isBooking = false;
    notifyListeners();
    return true;
  }
}
