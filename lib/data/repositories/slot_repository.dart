import '../models/slot_model.dart';
import '../../core/constants/app_constants.dart';

class SlotRepository {
  Future<List<DateOption>> getAvailableDates() async {
    await Future.delayed(AppConstants.mockNetworkDelay);
    final now = DateTime.now();
    return List.generate(7, (i) {
      final date = now.add(Duration(days: i));
      return DateOption(date: date, isSelected: i == 0);
    });
  }

  Future<List<SlotModel>> getSlotsForDate(DateTime date) async {
    await Future.delayed(AppConstants.mockNetworkDelay);

    // Mock booked/available pattern mirroring the Figma design.
    const times = [
      '08:00', '09:00', '10:00',
      '13:00', '14:00', '15:00',
      '18:00', '19:00', '20:00',
      '21:00', '22:00', '23:00',
    ];
    const bookedTimes = {'08:00', '13:00'};

    return times
        .map((t) => SlotModel(
      time: t,
      status: bookedTimes.contains(t)
          ? SlotStatus.booked
          : SlotStatus.available,
    ))
        .toList();
  }
}
