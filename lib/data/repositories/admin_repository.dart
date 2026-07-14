import '../models/admin_model.dart';
import '../../core/constants/app_constants.dart';

class AdminRepository {
  Future<AdminStats> getStats() async {
    await Future.delayed(AppConstants.mockNetworkDelay);
    return const AdminStats(
      todaysBookings: 24,
      todaysBookingsGrowthPercent: 12,
      revenue: 1420,
      activeCourts: 6,
      totalCourts: 8,
      cancellations: 2,
    );
  }

  Future<List<ScheduleRow>> getDailySchedule(DateTime date) async {
    await Future.delayed(AppConstants.mockNetworkDelay);
    return const [
      ScheduleRow(timeRange: '18:00 - 19:00', slots: [
        ScheduleSlot(courtName: 'Court 1', bookedBy: 'M. Jordan'),
        ScheduleSlot(courtName: 'Court 2'),
      ]),
      ScheduleRow(timeRange: '19:00 - 20:00', slots: [
        ScheduleSlot(courtName: 'Court 1', bookedBy: 'Corporate League', isCorporateLeague: true),
        ScheduleSlot(courtName: 'Court 2', bookedBy: 'Corporate League', isCorporateLeague: true),
      ]),
      ScheduleRow(timeRange: '20:00 - 21:00', slots: [
        ScheduleSlot(courtName: 'Court 1'),
        ScheduleSlot(courtName: 'Court 2', bookedBy: 'D. Wade'),
      ]),
    ];
  }

  Future<List<UpcomingMatch>> getUpcomingMatches() async {
    await Future.delayed(AppConstants.mockNetworkDelay);
    return const [
      UpcomingMatch(id: 'm1', title: 'Court 3 • Finals Prep', subtitle: 'Tonight at 21:00 • 10 Players'),
      UpcomingMatch(id: 'm2', title: 'Court 1 • Amateur League', subtitle: 'Tonight at 22:30 • Verified Game'),
    ];
  }
}
