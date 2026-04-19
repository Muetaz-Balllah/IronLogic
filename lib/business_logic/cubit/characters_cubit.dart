import 'package:bloc/bloc.dart';
import '../../data/models/characters.dart';
import '../../data/models/quote.dart';
import '../../data/repository/characters_repository.dart';
import 'package:flutter/widgets.dart';
import 'package:meta/meta.dart';

part 'characters_state.dart';

class CharactersCubit extends Cubit<CharactersState> {
  final CharactersRepository charactersRepository;


  CharactersCubit(this.charactersRepository) : super(CharactersInitial());

  void getAllCharacters() {
    charactersRepository.getAllCharacters().then((characters) {
      emit(CharactersLoaded(characters));
    });
  }
}

class QuoteCubit extends Cubit<CharactersState> {
  final QuotesRepository quotesRepository;

  QuoteCubit(this.quotesRepository) : super(CharactersInitial());

  void getQuotes(String charname) {
    quotesRepository.getCharactersQuotes(charname).then((quotes) {
      emit(QuotesLoaded(quotes));
    });
  }
}
