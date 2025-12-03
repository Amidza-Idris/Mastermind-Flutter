// lib/widgets/game_end_overlay.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../state/game_provider.dart';
import '../enums/peg_color.dart';

class GameEndOverlay extends ConsumerWidget {
  const GameEndOverlay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(gameProvider);

    return Positioned.fill(
      child: Container(
        color: Colors.black.withOpacity(0.6),
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  state.won ? "You cracked it!" : "Game Over",
                  style: const TextStyle(fontSize: 28),
                ),
                const SizedBox(height: 16),
                const Text("Secret:"),
                const SizedBox(height: 12),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: state.secret.map((c) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: c.toColor(),
                        shape: BoxShape.circle,
                        border: Border.all(width: 2, color: Colors.black),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => ref.read(gameProvider.notifier).reset(),
                  child: const Text("Play Again"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
