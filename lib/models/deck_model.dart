class DeckModel {
  final String deckId;
  int remaining;

  DeckModel({required this.deckId, required this.remaining});

  factory DeckModel.fromJson(Map<String, dynamic> json) {
    return DeckModel(deckId: json['deck_id'], remaining: json['remaining']);
  }
}
