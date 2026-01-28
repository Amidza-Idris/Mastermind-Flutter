// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'ui/start_page.dart';

void main() {
  runApp(const ProviderScope(child: MastermindApp()));
}

class MastermindApp extends StatelessWidget {
  const MastermindApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Mastermind",
      debugShowCheckedModeBanner: false,
      home: const StartPage(),
    );
  }
}
