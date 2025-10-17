import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:uno/components/card_back.dart';
import 'package:uno/constants/constants.dart';
import 'package:uno/models/card_model.dart';

class PlayingCard extends StatelessWidget {
  final CardModel card;
  final bool visible;
  final double size;
  final Function(CardModel)? onPlayCard;

  const PlayingCard({
    super.key,
    required this.card,
    this.visible = false,
    this.size = 1,
    this.onPlayCard,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onPlayCard != null) {
          onPlayCard!(card);
        }
      },
      child: Container(
        width: CARD_WIDTH,
        height: CARD_HEIGHT,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(4.0)),
        clipBehavior: Clip.antiAlias,
        child: visible
            ? CachedNetworkImage(
                imageUrl: card.image,
                width: CARD_WIDTH * size,
                height: CARD_HEIGHT * size,
              )
            : CardBack(size: size),
      ),
    );
  }
}
