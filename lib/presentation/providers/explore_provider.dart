import 'package:flutter/foundation.dart';
import '../../data/models/court_model.dart';
import '../../data/repositories/court_repository.dart';
import '../../core/utils/view_state.dart';

/// Holds state for the Explore ("Browse Courts") page.
///
/// The page only ever reads [state] and calls [loadCourts] /
/// [search] -- it never talks to [CourtRepository] directly. This
/// keeps the widget layer dumb and the business logic testable in
/// isolation from Flutter widgets.
class ExploreProvider extends ChangeNotifier {
  ExploreProvider({CourtRepository? repository})
      : _repository = repository ?? CourtRepository();

  final CourtRepository _repository;

  ViewState<List<CourtModel>> _state = const ViewState.loading();
  ViewState<List<CourtModel>> get state => _state;

  List<CourtModel> _allCourts = [];
  String _query = '';

  Future<void> loadCourts() async {
    _state = const ViewState.loading();
    notifyListeners();
    try {
      final courts = await _repository.getCourts();
      _allCourts = courts;
      _state = courts.isEmpty
          ? const ViewState.empty()
          : ViewState.success(_applyFilter(courts));
    } catch (e) {
      _state = ViewState.error('Could not load courts. Pull down to retry.');
    }
    notifyListeners();
  }

  void search(String query) {
    _query = query;
    final filtered = _applyFilter(_allCourts);
    _state = filtered.isEmpty ? const ViewState.empty() : ViewState.success(filtered);
    notifyListeners();
  }

  List<CourtModel> _applyFilter(List<CourtModel> courts) {
    if (_query.trim().isEmpty) return courts;
    final q = _query.toLowerCase();
    return courts
        .where((c) =>
    c.name.toLowerCase().contains(q) ||
        c.location.toLowerCase().contains(q))
        .toList();
  }
}
