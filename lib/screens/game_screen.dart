import 'package:flutter/material.dart';
import 'package:uno/components/game_board.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('UNO!')),
      body: GameBoard(),
    );
  }
}
