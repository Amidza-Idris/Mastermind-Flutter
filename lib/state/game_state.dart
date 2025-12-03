import 'dart:math';
import '../enums/peg_color.dart';
import '../models/row_guess.dart';

class GameState {
  final List<RowGuess> rows;
  final int activeRow;
  final PegColor? selectedColor;
  final List<PegColor> secret;
  final bool gameOver;
  final bool won;

  GameState({
    required this.rows,
    required this.activeRow,
    required this.selectedColor,
    required this.secret,
    required this.gameOver,
    required this.won,
  });

  factory GameState.initial({int rowsCount = 10}) {
    return GameState(
      rows: List.generate(
        rowsCount,
        (_) => RowGuess(
          pegs: List.filled(4, PegColor.none),
          feedback: List.filled(4, PegColor.none),
        ),
      ),
      activeRow: 0,
      selectedColor: null,
      secret: _generateSecret(),
      gameOver: false,
      won: false,
    );
  }

  static List<PegColor> _generateSecret() {
    final rand = Random.secure();
    final selectable = PegColorX.selectable;
    return List.generate(4, (_) => selectable[rand.nextInt(selectable.length)]);
  }

  GameState copyWith({
    List<RowGuess>? rows,
    int? activeRow,
    PegColor? selectedColor,
    List<PegColor>? secret,
    bool? gameOver,
    bool? won,
  }) {
    return GameState(
      rows: rows ?? this.rows,
      activeRow: activeRow ?? this.activeRow,
      selectedColor: selectedColor ?? this.selectedColor,
      secret: secret ?? this.secret,
      gameOver: gameOver ?? this.gameOver,
      won: won ?? this.won,
    );
  }
}
