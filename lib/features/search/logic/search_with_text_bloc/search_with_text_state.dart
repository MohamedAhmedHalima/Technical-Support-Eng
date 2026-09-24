part of 'search_with_text_bloc.dart';


@immutable
abstract class SearchWithTextState {}

class SearchWithTextInitial extends SearchWithTextState {}

class SearchWithTextLoading extends SearchWithTextState {}

class SearchWithTextSuccess extends SearchWithTextState {
  final SearchWithTextResponse result;

  SearchWithTextSuccess({required this.result});
}

class SearchWithTextFailed extends SearchWithTextState {
  final String error;
  SearchWithTextFailed({required this.error});
}

class ConnectionError extends SearchWithTextState {}