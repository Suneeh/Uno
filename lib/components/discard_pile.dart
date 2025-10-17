import 'package:flutter/material.dart';
import 'package:uno/components/playing_card.dart';
import 'package:uno/constants/constants.dart';
import 'package:uno/models/card_model.dart';

class DiscardPile extends StatelessWidget {
  final List<CardModel> cards;
  final double size;
  const DiscardPile({super.key, required this.cards, this.size = 1});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: CARD_WIDTH * size,
      height: CARD_HEIGHT * size,
      decoration: BoxDecoration(border: Border.all(color: Colors.black)),
      child: Stack(
        children: cards
            .map((card) => PlayingCard(card: card, size: size, visible: true))
            .toList(),
      ),
    );
  }
}
