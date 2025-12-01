import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'game_controller.dart';
import 'game_state.dart';

final gameProvider =
    NotifierProvider<GameController, GameState>(() {
  return GameController();
});
