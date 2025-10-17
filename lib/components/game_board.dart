import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uno/components/card_list.dart';
import 'package:uno/components/deck_pile.dart';
import 'package:uno/components/discard_pile.dart';
import 'package:uno/models/card_model.dart';
import 'package:uno/models/player_model.dart';
import 'package:uno/providers/game_provider.dart';

class GameBoard extends StatelessWidget {
  const GameBoard({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GameProvider>(
      builder: (context, model, child) {
        return model.currentDeck != null
            ? Stack(
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GestureDetector(
                          onTap: () async {
                            await model.drawCards(model.turn.currentPlayer);
                          },
                          child: DeckPile(
                            remaining: model.currentDeck!.remaining,
                          ),
                        ),
                        const SizedBox(width: 10),
                        DiscardPile(cards: model.discardPile),
                      ],
                    ),
                  ),
                  Align(
                    alignment: Alignment.topCenter,
                    child: CardList(player: model.players.last),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              if (model.turn.currentPlayer.isHuman)
                                ElevatedButton(
                                  onPressed: () {
                                    model.canEndTurn ? model.endTurn() : null;
                                  },
                                  child: const Text("End Turn"),
                                ),
                            ],
                          ),
                        ),
                        CardList(
                          player: model.players.firstWhere((p) => p.isHuman),
                          onPlayCard: (CardModel card) {
                            model.playCard(
                              card: card,
                              player: model.players.firstWhere(
                                (p) => p.isHuman,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              )
            : Center(
                child: TextButton(
                  onPressed: () async {
                    await model.newGame([
                      PlayerModel(name: 'You', isHuman: true),
                      PlayerModel(name: 'Bot', isHuman: false),
                    ]);
                  },
                  child: Text("New Game?"),
                ),
              );
      },
    );
  }
}
