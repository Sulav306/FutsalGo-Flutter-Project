import 'dart:async';

/// Repository interface for matchmaking operations.
abstract class MatchmakingRepository {
  Future<void> startMatchmaking();
  Future<void> stopMatchmaking();
  Stream<String> get matchStream; // emits opponent id or name when matched
}

/// Simple in-memory implementation that simulates matchmaking.
class InMemoryMatchmakingRepository implements MatchmakingRepository {
  final StreamController<String> _controller = StreamController<String>.broadcast();
  Timer? _timer;

  @override
  Stream<String> get matchStream => _controller.stream;

  @override
  Future<void> startMatchmaking() async {
    // simulate network / matchmaking delay
    _timer?.cancel();
    _timer = Timer(const Duration(seconds: 3), () {
      _controller.add('Opponent_${DateTime.now().millisecondsSinceEpoch % 10000}');
    });
  }

  @override
  Future<void> stopMatchmaking() async {
    _timer?.cancel();
    // notify cancellation if needed
  }

  void dispose() {
    _timer?.cancel();
    _controller.close();
  }
}
