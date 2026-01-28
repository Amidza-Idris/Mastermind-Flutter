// lib/widgets/row_guess.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../state/game_provider.dart';
import '../enums/peg_color.dart';
import '../enums/game_mode.dart';

class RowGuessWidget extends ConsumerWidget {
  final int rowIndex;
  final GameMode mode;
  const RowGuessWidget({super.key, required this.rowIndex, required this.mode});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(gameProvider(mode));
    final row = state.rows[rowIndex];
    final active = state.activeRow == rowIndex;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: row.locked ? Colors.grey.shade200 : Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Text("${state.rows.length - rowIndex}",
                style: const TextStyle(fontSize: 18)),
          ),

          // Guess circles
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(row.pegs.length, (pegIndex) {
                return GestureDetector(
                  onTap: active
                      ? () =>
                          ref.read(gameProvider(mode).notifier).placePeg(pegIndex)
                      : null,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: row.pegs[pegIndex].toColor(),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: active && mode == GameMode.humanGuesses
                            ? Colors.black
                            : Colors.grey,
                        width: 2,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),

          // Feedback small pegs
          SizedBox(
            width: 40,
            child: Wrap(
              spacing: 4,
              runSpacing: 4,
              children: List.generate(row.feedback.length, (feedbackPegIndex) {
                final feedbackColor = row.feedback[feedbackPegIndex];
                return GestureDetector(
                  onTap: mode == GameMode.machineGuesses && active && !row.locked
                      ? () => ref
                          .read(gameProvider(mode).notifier)
                          .placeFeedbackPeg(feedbackPegIndex)
                      : null,
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      color: feedbackColor == PegColor.red
                          ? Colors.red
                          : feedbackColor == PegColor.grey
                              ? Colors.orange
                              : Colors.transparent,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: mode == GameMode.machineGuesses &&
                                active &&
                                !row.locked
                            ? Colors.black
                            : Colors.grey,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
