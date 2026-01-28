import '../enums/peg_color.dart';

// Helper function to evaluate a guess against a secret and return feedback pegs
List<PegColor> evaluateGuess(List<PegColor> guess, List<PegColor> secret) {
  final reds = <int>{};
  final whites = <int>{};

  // Create mutable copies for evaluation
  final List<PegColor> tempSecret = List.from(secret);
  final List<PegColor> tempGuess = List.from(guess);

  // REDS - correct color and position
  for (int i = 0; i < 4; i++) {
    if (tempGuess[i] == tempSecret[i]) {
      reds.add(i);
      tempGuess[i] = PegColor.none; // Mark as used
      tempSecret[i] = PegColor.none; // Mark as used
    }
  }

  // WHITES - correct color, wrong position
  for (int i = 0; i < 4; i++) {
    if (tempGuess[i] != PegColor.none) {
      for (int j = 0; j < 4; j++) {
        if (tempSecret[j] != PegColor.none && tempGuess[i] == tempSecret[j]) {
          whites.add(i);
          tempSecret[j] = PegColor.none; // Mark as used
          break;
        }
      }
    }
  }

  return [
    ...List.filled(reds.length, PegColor.red),
    ...List.filled(whites.length, PegColor.grey),
    ...List.filled(4 - reds.length - whites.length, PegColor.none),
  ];
}

List<List<PegColor>> generateCombinations() {
  final List<List<PegColor>> combinations = [];
  final selectableColors = PegColorX.selectable;
  const int codeLength = 4;

  void generatePermutations(int k, List<PegColor> currentPermutation) {
    if (k == codeLength) {
      combinations.add(List.from(currentPermutation));
      return;
    }

    for (int i = 0; i < selectableColors.length; i++) {
      final PegColor color = selectableColors[i];
      if (!currentPermutation.contains(color)) {
        currentPermutation.add(color);
        generatePermutations(k + 1, currentPermutation);
        currentPermutation.removeLast(); // Backtrack
      }
    }
  }

  generatePermutations(0, []);
  return combinations;
}

List<List<PegColor>> reduceCombinations(
  List<List<PegColor>> possibleCombinations,
  List<PegColor> machineGuess,
  List<PegColor> userFeedback,
) {
  final List<List<PegColor>> reducedList = [];

  for (final possibleSecret in possibleCombinations) {
    final simulatedFeedback = evaluateGuess(machineGuess, possibleSecret);

    // Check if the simulated feedback matches the actual user feedback
    bool feedbackMatches = true;
    for (int i = 0; i < 4; i++) {
      if (simulatedFeedback[i] != userFeedback[i]) {
        feedbackMatches = false;
        break;
      }
    }

    if (feedbackMatches) {
      reducedList.add(possibleSecret);
    }
  }
  return reducedList;
}

