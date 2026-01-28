// lib/widgets/colors_panel.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../state/game_provider.dart';
import '../enums/peg_color.dart';
import '../enums/game_mode.dart';

class ColorsPanel extends ConsumerWidget {
  final GameMode mode;
  const ColorsPanel({super.key, required this.mode});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(gameProvider(mode));

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      color: Colors.grey.shade200,
      child: Column(
        children: PegColorX.selectable.map((color) {
          final selected = state.selectedColor == color;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                ref.read(gameProvider(mode).notifier).selectColor(color);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                margin: const EdgeInsets.all(10),
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: color.toColor(),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected ? Colors.white : Colors.black26,
                    width: selected ? 4 : 1,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
