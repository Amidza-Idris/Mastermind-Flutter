import 'dart:math';
import '../enums/peg_color.dart';
import '../models/row_guess.dart';
import '../services/combination_generator.dart';

class GameState {
  final List<RowGuess> rows;
  final int activeRow;
  final PegColor? selectedColor;
  final List<PegColor> secret;
  final bool gameOver;
  final bool won;
  final bool cheated;
  final List<List<PegColor>> allCombinations;

  GameState({
    required this.rows,
    required this.activeRow,
    required this.selectedColor,
    required this.secret,
    required this.gameOver,
    required this.won,
    required this.cheated,
    required this.allCombinations,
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
      cheated: false,
      allCombinations: generateCombinations(),
    );
  }

  static List<PegColor> _generateSecret() {
    final rand = Random.secure();
    final selectable = PegColorX.selectable;
    List<PegColor> secret = [];
    while (secret.length < 4) {
      final color = selectable[rand.nextInt(selectable.length)];
      if (!secret.contains(color)) {
        secret.add(color);
      }
    }
    return secret;
  }

  GameState copyWith({
    List<RowGuess>? rows,
    int? activeRow,
    PegColor? selectedColor,
    List<PegColor>? secret,
    bool? gameOver,
    bool? won,
    bool? cheated,
    List<List<PegColor>>? allCombinations,
  }) {
    return GameState(
      rows: rows ?? this.rows,
      activeRow: activeRow ?? this.activeRow,
      selectedColor: selectedColor ?? this.selectedColor,
      secret: secret ?? this.secret,
      gameOver: gameOver ?? this.gameOver,
      won: won ?? this.won,
      cheated: cheated ?? this.cheated,
      allCombinations: allCombinations ?? this.allCombinations,
    );
  }
}
