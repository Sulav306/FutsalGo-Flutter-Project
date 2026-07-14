/// The 4 stat cards at the top of the Admin dashboard.
class AdminStats {
  final int todaysBookings;
  final double todaysBookingsGrowthPercent;
  final double revenue;
  final int activeCourts;
  final int totalCourts;
  final int cancellations;

  const AdminStats({
    required this.todaysBookings,
    required this.todaysBookingsGrowthPercent,
    required this.revenue,
    required this.activeCourts,
    required this.totalCourts,
    required this.cancellations,
  });
}

/// One cell in the daily schedule grid (court x time).
class ScheduleSlot {
  final String courtName;
  final String? bookedBy; // null/empty => Available
  final bool isCorporateLeague;

  const ScheduleSlot({required this.courtName, this.bookedBy, this.isCorporateLeague = false});

  bool get isAvailable => bookedBy == null || bookedBy!.isEmpty;
}

/// One row of the daily schedule: a time range + a slot per court.
class ScheduleRow {
  final String timeRange;
  final List<ScheduleSlot> slots;

  const ScheduleRow({required this.timeRange, required this.slots});
}

/// A match listed under "Upcoming Matches" with edit/cancel actions.
class UpcomingMatch {
  final String id;
  final String title;
  final String subtitle;

  const UpcomingMatch({required this.id, required this.title, required this.subtitle});
}
