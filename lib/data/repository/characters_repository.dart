import '../models/characters.dart';
import '../models/quote.dart';
import '../web_services/characters_web_services.dart';

class CharactersRepository {
  final CharactersWebServices charactersWebServices;

  CharactersRepository(this.charactersWebServices);

  Future<List<Character>> getAllCharacters() async {
    final characters = await charactersWebServices.getAllCharacters();

    return characters
        .map((character) => Character.fromJson(character))
        .toList();
  }
}

class QuotesRepository {
  final QuotesWebServices quotesWebServices;

  QuotesRepository(this.quotesWebServices);

  Future<List<Quote>> getCharactersQuotes(String charName) async {
    final quotes = await quotesWebServices.getCharactersQuotes(charName);
    List<dynamic> q = [];
    if (quotes.length > 0) {
      q = quotes[0]["quotes"];
    }
    return q.map((quote) => Quote.fromJson(quote)).toList();
  }
}
