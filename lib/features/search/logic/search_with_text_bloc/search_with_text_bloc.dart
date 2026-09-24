import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:environment/core/network/bloc_helper.dart';
import 'package:environment/features/search/data/models/search_with_text.dart';
import 'package:environment/features/search/data/repositories/search_repo.dart';


part 'search_with_text_event.dart';
part 'search_with_text_state.dart';

class SearchWithTextBloc extends Bloc<SearchWithTextEvent, SearchWithTextState> {
  SearchWithTextBloc() : super(SearchWithTextInitial()) {
    on<SearchWithText>(_onSearchWithText);
  }
  Future<void> _onSearchWithText(
      SearchWithText event,
      Emitter<SearchWithTextState> emit,
      ) async {
    await BlocHelper().handleRequestWithData<SearchWithTextState, SearchWithTextResponse>(
      request: () =>
          SearchRepo.searchWithText(searchText: event.searchText,),
      mapData: (response) => SearchWithTextResponse.fromJson(response),
      emit: emit,
      loadingState: SearchWithTextLoading(),
      failedState: (msg) => SearchWithTextFailed(error: msg),
      successState: (data) => SearchWithTextSuccess(result: data),

    );
  }
}
