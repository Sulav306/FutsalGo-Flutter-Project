import 'matchmaking_repository.dart';

/// Use-case layer: orchestrates matchmaking operations.
class MatchmakingUseCase {
  final MatchmakingRepository repository;
  MatchmakingUseCase(this.repository);

  Future<void> start() => repository.startMatchmaking();
  Future<void> stop() => repository.stopMatchmaking();
  Stream<String> get onMatchFound => repository.matchStream;
}
