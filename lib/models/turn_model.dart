import 'package:uno/models/player_model.dart';

class TurnModel {
  final List<PlayerModel> players;
  int index;
  PlayerModel currentPlayer;
  int drawCount;
  int actionCount;

  TurnModel({
    required this.players,
    required this.currentPlayer,
    this.index = 0,
    this.drawCount = 0,
    this.actionCount = 0,
  });

  void nextTurn() {
    index += 1;
    currentPlayer = players[index % players.length];
    drawCount = 0;
    actionCount = 0;
  }

  // TODO players.firstWhere(p => p != currentPlayer);
  PlayerModel get nextPlayer => players[(index + 1) % players.length];
}
