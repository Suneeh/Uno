import 'package:uno/models/card_model.dart';

class PlayerModel {
  final String name;
  final bool isHuman;
  List<CardModel> cards;

  PlayerModel({
    required this.name,
    this.cards = const [],
    this.isHuman = false,
  });

  void addCards(List<CardModel> newCards) {
    //cards.addAll(newCards);
    cards = [...cards, ...newCards];
  }

  void removeCard(CardModel card) {
    cards.removeWhere((c) => c.value == card.value && c.suit == card.suit);
  }
}
