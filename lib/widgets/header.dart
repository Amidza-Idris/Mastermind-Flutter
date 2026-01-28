// lib/widgets/header.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../enums/game_mode.dart';
import '../state/game_provider.dart';

class Header extends ConsumerWidget {
  final GameMode mode;
  const Header({super.key, required this.mode});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      color: const Color(0xFFDFF6FF),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Mastermind",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Text(
                  mode == GameMode.humanGuesses ? "Human Guesses" : "Machine Guesses",
                  style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),
          Column(
            children: [
              ElevatedButton(
                onPressed: () => ref.read(gameProvider(mode).notifier).reset(),
                child: const Text("Reset Game"),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Change Mode"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
