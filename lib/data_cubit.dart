import 'package:bloc/bloc.dart';
import 'package:something/entry.dart';

class DataCubit extends Cubit<List<Character>> {
  DataCubit() : super(List.empty());

  void copy(List<Character> characters) => emit(characters);
  
  List<Character> search(String query, {int limit = 10}) => state
    .where((character) => character.name.startsWith(query))
    .take(limit)
    .toList();

  
}