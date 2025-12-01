import '../widgets/row_guess.dart';
import '../enums/peg_color.dart';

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

  factory GameState.initial() {
    return GameState(
      rows: List.generate(
        10,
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

  static List<PegColor> _generateSecret() {
    final colors = PegColor.selectable;
    colors.shuffle();
    return List.generate(4, (i) => colors[i]);
  }
}
