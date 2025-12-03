import '../enums/peg_color.dart';

class RowGuess {
  final List<PegColor> pegs;
  final List<PegColor> feedback;
  final bool locked;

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
      pegs: pegs ?? List.from(this.pegs),
      feedback: feedback ?? List.from(this.feedback),
      locked: locked ?? this.locked,
    );
  }
}
