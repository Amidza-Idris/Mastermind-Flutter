import 'package:riverpod/riverpod.dart';
import '../enums/peg_color.dart';
import 'game_state.dart';
import '../services/combination_generator.dart' as comb_gen;

class GameController extends Notifier<GameState> {
  @override
  GameState build() {
    final initialState = GameState.initial();
    // Schedule the first machine guess to happen after the first frame
    Future.microtask(() {
      if (state.rows[0].pegs.every((p) => p == PegColor.none)) {
        nextMachineTurn();
      }
    });
    return initialState;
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
      return;
    }

    final feedback = comb_gen.evaluateGuess(row.pegs, state.secret);

    final updatedRow = row.copyWith(
      feedback: feedback,
      locked: true,
    );

    final updatedRows = [...state.rows];
    updatedRows[state.activeRow] = updatedRow;

    final won = feedback.where((c) => c == PegColor.red).length == 4;

    state = state.copyWith(
      rows: updatedRows,
      activeRow: won || state.activeRow == state.rows.length - 1
          ? state.activeRow
          : state.activeRow + 1,
      gameOver: won || state.activeRow == state.rows.length - 1,
      won: won,
    );
  }

  void processMachineFeedback() {
    final currentRow = state.rows[state.activeRow];
    final machineGuess = currentRow.pegs;
    final userFeedback = currentRow.feedback;

    if (userFeedback.contains(PegColor.none)) {
      return;
    }

    final updatedRowsAfterLock = [...state.rows];
    updatedRowsAfterLock[state.activeRow] =
        currentRow.copyWith(locked: true);

    final newCombinations = comb_gen.reduceCombinations(
      state.allCombinations,
      machineGuess,
      userFeedback,
    );

    final won = userFeedback.where((c) => c == PegColor.red).length == 4;

    if (won) {
      state = state.copyWith(
        rows: updatedRowsAfterLock,
        gameOver: true,
        won: true,
      );
      return;
    }

    if (newCombinations.isEmpty) {
      state = state.copyWith(
        rows: updatedRowsAfterLock,
        gameOver: true,
        won: false,
        cheated: true,
      );
      return;
    }

    state = state.copyWith(
      rows: updatedRowsAfterLock,
      allCombinations: newCombinations,
    );

    nextMachineTurn();
  }

  void nextMachineTurn() {
    if (state.gameOver) return;

    if (state.activeRow == state.rows.length - 1 ||
        state.allCombinations.isEmpty) {
      state = state.copyWith(
        gameOver: true,
        won: false,
        cheated: state.allCombinations.isEmpty,
      );
      return;
    }

    final nextActiveRow = state.activeRow + 1;
    final machineGuess = state.allCombinations.first;
    final nextRow = state.rows[nextActiveRow]
        .copyWith(pegs: List<PegColor>.from(machineGuess));

    final updatedRows = [...state.rows];
    updatedRows[nextActiveRow] = nextRow;

    state = state.copyWith(
      rows: updatedRows,
      activeRow: nextActiveRow,
    );
  }

  void placeFeedbackPeg(int pegIndex) {
    if (state.gameOver) return;

    final row = state.rows[state.activeRow];
    final currentFeedback = row.feedback[pegIndex];
    final nextFeedback = _getNextFeedbackColor(currentFeedback);

    final updatedFeedback = [...row.feedback];
    updatedFeedback[pegIndex] = nextFeedback;

    final updatedRow = row.copyWith(feedback: updatedFeedback);

    final updatedRows = [...state.rows];
    updatedRows[state.activeRow] = updatedRow;

    state = state.copyWith(rows: updatedRows);
  }

  PegColor _getNextFeedbackColor(PegColor current) {
    if (current == PegColor.none) return PegColor.red;
    if (current == PegColor.red) return PegColor.grey;
    return PegColor.none;
  }

  void reset() {
    state = GameState.initial();
  }
}
