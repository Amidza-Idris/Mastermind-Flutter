// lib/widgets/colors_panel.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../state/game_provider.dart';
import '../enums/peg_color.dart';

class ColorsPanel extends ConsumerWidget {
  const ColorsPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(gameProvider);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      color: const Color(0xFFDFF6FF),
      child: Column(
        children: PegColorX.selectable.map((color) {
          final selected = state.selectedColor == color;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                ref.read(gameProvider.notifier).selectColor(color);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                margin: const EdgeInsets.all(8),
                width: 42,
                height: 42,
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
