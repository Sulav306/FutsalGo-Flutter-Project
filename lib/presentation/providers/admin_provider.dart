import 'package:flutter/foundation.dart';
import '../../data/models/admin_model.dart';
import '../../data/repositories/admin_repository.dart';
import '../../core/utils/view_state.dart';

class AdminDashboardData {
  final AdminStats stats;
  final List<ScheduleRow> schedule;
  final List<UpcomingMatch> matches;

  const AdminDashboardData({
    required this.stats,
    required this.schedule,
    required this.matches,
  });
}

class AdminProvider extends ChangeNotifier {
  AdminProvider({AdminRepository? repository})
      : _repository = repository ?? AdminRepository();

  final AdminRepository _repository;

  ViewState<AdminDashboardData> _state = const ViewState.loading();
  ViewState<AdminDashboardData> get state => _state;

  DateTime _scheduleDate = DateTime.now();
  DateTime get scheduleDate => _scheduleDate;

  Future<void> load() async {
    _state = const ViewState.loading();
    notifyListeners();
    try {
      final results = await Future.wait([
        _repository.getStats(),
        _repository.getDailySchedule(_scheduleDate),
        _repository.getUpcomingMatches(),
      ]);
      _state = ViewState.success(
        AdminDashboardData(
          stats: results[0] as AdminStats,
          schedule: results[1] as List<ScheduleRow>,
          matches: results[2] as List<UpcomingMatch>,
        ),
      );
    } catch (e) {
      _state = const ViewState.error('Could not load admin data.');
    }
    notifyListeners();
  }

  void changeScheduleDate(DateTime date) {
    _scheduleDate = date;
    load();
  }
}
