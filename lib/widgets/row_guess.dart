import '../enums/peg_color.dart';

class RowGuess {
  final List<PegColor> pegs;       // 4 code pegs
  final List<PegColor> feedback;   // red/white pegs
  final bool locked;               // row already evaluated

  RowGuess({
    required this.pegs,
    required this.feedback,
    this.locked = false,
  });

  RowGuess copyWith({
    List<PegColor>? pegs,
    List<PegColor>? feedback,
    bool? locked,
  }) {
    return RowGuess(
      pegs: pegs ?? this.pegs,
      feedback: feedback ?? this.feedback,
      locked: locked ?? this.locked,
    );
  }
}