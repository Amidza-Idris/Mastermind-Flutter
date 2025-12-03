// lib/widgets/footer.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../state/game_provider.dart';
import '../enums/peg_color.dart';

class Footer extends ConsumerWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(gameProvider);
    final row = state.rows[state.activeRow];
    final isComplete = !row.pegs.contains(PegColor.none);

    return Container(
      color: const Color(0xFFDFF6FF),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ElevatedButton(
            onPressed:
                state.gameOver || !isComplete ? null : () => ref.read(gameProvider.notifier).checkRow(),
            child: const Text("Check"),
          ),
          ElevatedButton(
            onPressed: () => ref.read(gameProvider.notifier).reset(),
            child: const Text("New Game"),
          ),
        ],
      ),
    );
  }
}
