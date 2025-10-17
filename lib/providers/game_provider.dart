import 'package:flutter/material.dart';
import 'package:uno/models/card_model.dart';
import 'package:uno/models/deck_model.dart';
import 'package:uno/models/player_model.dart';
import 'package:uno/models/turn_model.dart';
import 'package:uno/services/deck_service.dart';

class GameProvider with ChangeNotifier {
  GameProvider() {
    _service = DeckService();
  }

  late DeckService _service;

  late TurnModel _turn;
  TurnModel get turn => _turn;

  DeckModel? _currentDeck;
  DeckModel? get currentDeck => _currentDeck;

  List<PlayerModel> _players = [];
  List<PlayerModel> get players => _players;

  List<CardModel> _discardPile = [];
  List<CardModel> get discardPile => _discardPile;
  CardModel? get currentCard => _discardPile.isEmpty ? null : _discardPile.last;

  Map<String, dynamic> gameState = {};

  Future<void> newGame(List<PlayerModel> players) async {
    _currentDeck = await _service.getNewDeck();
    _players = players;
    _discardPile = [];
    _turn = TurnModel(players: players, currentPlayer: players.first);
    setupBoard();

    notifyListeners();
  }

  bool get canDrawCards {
    return turn.drawCount < 1;
  }

  Future<void> drawCards(PlayerModel player, {int count = 1}) async {
    if (currentDeck == null) return;
    if (!canDrawCards) return;

    final draw = await _service.drawCards(currentDeck!, count: count);
    player.addCards(draw.cards);
    _turn.drawCount += count;
    _currentDeck!.remaining = draw.remaining;

    notifyListeners();
  }

  Future<void> setupBoard() async {}

  bool get canEndTurn {
    return turn.drawCount > 0;
  }

  void endTurn() {
    _turn.nextTurn();

    if (turn.currentPlayer.isHuman == false) {
      botTurn();
    }

    notifyListeners();
  }

  Future<void> botTurn() async {
    await drawCards(_turn.currentPlayer);
    await Future.delayed(const Duration(milliseconds: 500));

    if (_turn.currentPlayer.cards.isNotEmpty) {
      await playCard(
        card: _turn.currentPlayer.cards.first,
        player: _turn.currentPlayer,
      );
    }
    if (canEndTurn) endTurn();
  }

  bool canPlayCard(CardModel card) {
    return _turn.actionCount < 1;
  }

  Future<void> playCard({
    required CardModel card,
    required PlayerModel player,
  }) async {
    if (!canPlayCard(card)) return;

    player.removeCard(card);
    _discardPile.add(card);
    await applyCardEffect(card);
    _turn.actionCount += 1;
    notifyListeners();
  }

  Future<void> applyCardEffect(CardModel card) async {}
}
