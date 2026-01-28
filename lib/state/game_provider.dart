import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../enums/game_mode.dart';
import 'game_controller.dart';
import 'game_state.dart';

// Create a separate provider for each game mode
final gameProvider = NotifierProvider.family<GameController, GameState, GameMode>(
  (_) => GameController(),
);
