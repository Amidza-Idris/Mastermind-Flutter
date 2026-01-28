// lib/ui/game_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../enums/game_mode.dart';
import '../widgets/header.dart';
import '../widgets/colors_panel.dart';
import '../widgets/footer.dart';
import '../widgets/game_end_overlay.dart';
import '../widgets/row_guess.dart';
import '../state/game_provider.dart';

class GamePage extends ConsumerWidget {
  final GameMode mode;
  const GamePage({super.key, required this.mode});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(gameProvider(mode));

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Container(
            width: 600,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Stack(
              children: [
                Column(
                  children: [
                    Header(mode: mode),
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: Container(
                              color: const Color(0xFFDFF6FF),
                              padding: const EdgeInsets.all(8),
                              child: Column(
                                children: List.generate(
                                  state.rows.length,
                                  (i) => Expanded(
                                    child: RowGuessWidget(rowIndex: i, mode: mode),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          if (mode == GameMode.humanGuesses)
                            Expanded(
                              flex: 1,
                              child: ColorsPanel(mode: mode),
                            ),
                        ],
                      ),
                    ),
                    Footer(mode: mode),
                  ],
                ),

                if (state.gameOver) GameEndOverlay(mode: mode),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
