part of 'search_with_text_bloc.dart';

@immutable
abstract class SearchWithTextEvent {}

class SearchWithText extends SearchWithTextEvent {
  final String  searchText;

  SearchWithText({required this.searchText});
}