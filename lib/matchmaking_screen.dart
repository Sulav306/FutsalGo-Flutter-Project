import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'matchmaking_provider.dart';
import 'matchmaking_repository.dart';
import 'matchmaking_usecase.dart';

class MatchmakingScreen extends StatelessWidget {
  const MatchmakingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<MatchmakingProvider>(
      create: (_) => MatchmakingProvider(MatchmakingUseCase(InMemoryMatchmakingRepository())),
      child: const _MatchmakingView(),
    );
  }
}

class _MatchmakingView extends StatelessWidget {
  const _MatchmakingView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MatchmakingProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Matchmaking')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (provider.status == MatchmakingStatus.idle) ...[
              const Text('Status: Idle', textAlign: TextAlign.center),
            ] else if (provider.status == MatchmakingStatus.searching) ...[
              const Center(child: CircularProgressIndicator()),
              const SizedBox(height: 12),
              const Text('Searching for opponent...', textAlign: TextAlign.center),
            ] else if (provider.status == MatchmakingStatus.matched) ...[
              const Icon(Icons.check_circle, size: 72, color: Colors.green),
              const SizedBox(height: 12),
              Text('Matched with: ${''}', textAlign: TextAlign.center),
              // show actual opponent below
              const SizedBox(height: 8),
              Text(provider.opponent ?? 'Unknown', textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ],
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: provider.status == MatchmakingStatus.searching
                  ? () => provider.stopMatchmaking()
                  : () => provider.startMatchmaking(),
              child: Text(provider.status == MatchmakingStatus.searching ? 'Stop' : 'Start Matchmaking'),
            ),
          ],
        ),
      ),
    );
  }
}
