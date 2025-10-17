import 'package:uno/models/deck_model.dart';
import 'package:uno/models/draw_model.dart';
import 'package:uno/services/api_service.dart';

class DeckService extends ApiService {
  Future<DeckModel> getNewDeck() async {
    final data = await httpGet('/deck/new/shuffle', const {});
    return DeckModel.fromJson(data);
  }

  Future<DrawModel> drawCards(DeckModel deck, {int count = 1}) async {
    final data = await httpGet('/deck/${deck.deckId}/draw', {'count': count});
    return DrawModel.fromJson(data);
  }
}
