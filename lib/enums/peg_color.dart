import 'package:flutter/material.dart';

enum PegColor {
  grey,
  black,
  blue,
  brown,
  green,
  orange,
  red,
  purple,
  none,
}

extension PegColorX on PegColor {
  Color toColor() {
    switch (this) {
      case PegColor.grey:
        return Colors.grey.shade300;
      case PegColor.black:
        return Colors.black;
      case PegColor.blue:
        return const Color(0xFF1890FF);
      case PegColor.brown:
        return const Color(0xFF555024);
      case PegColor.green:
        return const Color(0xFF1DA57A);
      case PegColor.orange:
        return const Color(0xFFF39C12);
      case PegColor.red:
        return const Color(0xFFF5222D);
      case PegColor.purple:
        return const Color(0xFF8E44AD);
      case PegColor.none:
        return Colors.transparent;
    }
  }

  static List<PegColor> get selectable => [
        PegColor.blue,
        PegColor.black,
        PegColor.grey,
        PegColor.brown,
        PegColor.green,
        PegColor.orange,
        PegColor.red,
        PegColor.purple,
      ];
}
