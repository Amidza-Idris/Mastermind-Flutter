import 'package:riverpod/riverpod.dart';
import '../enums/peg_color.dart';
import 'game_state.dart';

class GameController extends Notifier<GameState> {
  @override
  GameState build() {
    return GameState.initial();
  }

  void selectColor(PegColor color) {
    state = state.copyWith(selectedColor: color);
  }

  void placePeg(int pegIndex) {
    if (state.gameOver) return;
    if (state.selectedColor == null) return;

    final row = state.rows[state.activeRow];
    final updatedPegs = [...row.pegs];
    updatedPegs[pegIndex] = state.selectedColor!;

    final updatedRow = row.copyWith(pegs: updatedPegs);

    final updatedRows = [...state.rows];
    updatedRows[state.activeRow] = updatedRow;

    state = state.copyWith(rows: updatedRows);
  }

  void checkRow() {
    final row = state.rows[state.activeRow];

    if (row.pegs.contains(PegColor.none)) {
      return; // incomplete row
    }

    final feedback = _evaluateRow(row.pegs, state.secret);

    final updatedRow = row.copyWith(
      feedback: feedback,
      locked: true,
    );

    final updatedRows = [...state.rows];
    updatedRows[state.activeRow] = updatedRow;

    final won = feedback.where((c) => c == PegColor.red).length == 4;
    final lastRow = state.activeRow == state.rows.length - 1;

    state = state.copyWith(
      rows: updatedRows,
      activeRow: won || lastRow ? state.activeRow : state.activeRow + 1,
      gameOver: won || lastRow,
      won: won,
    );
  }

  List<PegColor> _evaluateRow(
      List<PegColor> guess, List<PegColor> secret) {
    final reds = <int>{};
    final whites = <int>{};

    // REDS - correct color and position
    for (int i = 0; i < 4; i++) {
      if (guess[i] == secret[i]) reds.add(i);
    }

    final remainingSecret = <int>[];
    final remainingGuess = <int>[];

    for (int i = 0; i < 4; i++) {
      if (!reds.contains(i)) {
        remainingSecret.add(i);
        remainingGuess.add(i);
      }
    }

    // WHITES - correct color, wrong position
    for (final g in remainingGuess) {
      for (final s in remainingSecret) {
        if (guess[g] == secret[s] && !whites.contains(g)) {
          whites.add(g);
          break;
        }
      }
    }

    return [
      ...List.filled(reds.length, PegColor.red),
      ...List.filled(whites.length, PegColor.white),
      ...List.filled(4 - reds.length - whites.length, PegColor.none),
    ];
  }

  void reset() {
    state = GameState.initial();
  }
}
