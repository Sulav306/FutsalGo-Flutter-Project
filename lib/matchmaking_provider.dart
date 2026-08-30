import 'dart:async';

import 'package:flutter/foundation.dart';

import 'matchmaking_repository.dart';
import 'matchmaking_usecase.dart';

enum MatchmakingStatus { idle, searching, matched }

class MatchmakingProvider extends ChangeNotifier {
  final MatchmakingUseCase _useCase;
  StreamSubscription<String>? _sub;

  MatchmakingStatus _status = MatchmakingStatus.idle;
  MatchmakingStatus get status => _status;

  String? _opponent;
  String? get opponent => _opponent;

  MatchmakingProvider(this._useCase) {
    _sub = _useCase.onMatchFound.listen((op) {
      _opponent = op;
      _status = MatchmakingStatus.matched;
      notifyListeners();
    });
  }

  Future<void> startMatchmaking() async {
    if (_status == MatchmakingStatus.searching) return;
    _status = MatchmakingStatus.searching;
    _opponent = null;
    notifyListeners();
    await _useCase.start();
  }

  Future<void> stopMatchmaking() async {
    if (_status == MatchmakingStatus.idle) return;
    await _useCase.stop();
    _status = MatchmakingStatus.idle;
    _opponent = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _sub?.cancel();
    if (_useCase is InMemoryMatchmakingRepository) {
      // If underlying repository has dispose, call it (safe cast)
      try {
        ( (_useCase as dynamic).repository as InMemoryMatchmakingRepository ).dispose();
      } catch (_) {}
    }
    super.dispose();
  }
}
