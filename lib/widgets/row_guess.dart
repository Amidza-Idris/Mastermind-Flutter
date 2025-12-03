// lib/widgets/row_guess.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../state/game_provider.dart';
import '../enums/peg_color.dart';

class RowGuessWidget extends ConsumerWidget {
  final int rowIndex;
  const RowGuessWidget({super.key, required this.rowIndex});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(gameProvider);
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
                          ref.read(gameProvider.notifier).placePeg(pegIndex)
                      : null,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: row.pegs[pegIndex].toColor(),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: active ? Colors.black : Colors.grey,
                        width: 2,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),

          // Feedback small pegs
          Wrap(
            spacing: 4,
            runSpacing: 4,
            children: row.feedback.map((f) {
              return Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: f == PegColor.red
                      ? Colors.red
                      : f == PegColor.white
                          ? Colors.white
                          : Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.black),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
