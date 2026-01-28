// lib/widgets/footer.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../state/game_provider.dart';
import '../enums/peg_color.dart';
import '../enums/game_mode.dart';

class Footer extends ConsumerWidget {
  final GameMode mode;
  const Footer({super.key, required this.mode});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(gameProvider(mode));
    final row = state.rows[state.activeRow];
    final isComplete = !row.pegs.contains(PegColor.none);

    return Container(
      color: const Color(0xFFDFF6FF),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (mode == GameMode.humanGuesses)
            ElevatedButton(
              onPressed: state.gameOver || !isComplete
                  ? null
                  : () => ref.read(gameProvider(mode).notifier).checkRow(),
              child: const Text("Check"),
            )
          else // Machine guesses mode
            ElevatedButton(
              onPressed: state.gameOver || row.feedback.contains(PegColor.none)
                  ? null
                  : () => ref.read(gameProvider(mode).notifier).processMachineFeedback(),
              child: const Text("Confirm Feedback"),
            ),
          ElevatedButton(
            onPressed: () => ref.read(gameProvider(mode).notifier).reset(),
            child: const Text("New Game"),
          ),
        ],
      ),
    );
  }
}
