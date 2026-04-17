import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stream_transform/stream_transform.dart';

import '../../core/constants/app_constants.dart';
import '../../data/repositories/geocoding_repository.dart';
import 'search_event.dart';
import 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  SearchBloc({required GeocodingRepository repository})
      : _repository = repository,
        super(const SearchInitial()) {
    on<SearchCities>(
      _onSearchCities,
      transformer: (events, mapper) =>
          events.debounce(AppConstants.searchDebounce).switchMap(mapper),
    );
    on<ClearSearch>(_onClearSearch);
  }

  final GeocodingRepository _repository;

  Future<void> _onSearchCities(
    SearchCities event,
    Emitter<SearchState> emit,
  ) async {
    if (event.query.trim().isEmpty) {
      emit(const SearchInitial());
      return;
    }

    emit(const SearchLoading());

    try {
      final results = await _repository.searchCities(event.query);
      emit(SearchLoaded(results: results));
    } catch (e) {
      emit(SearchError(message: e.toString()));
    }
  }

  void _onClearSearch(ClearSearch event, Emitter<SearchState> emit) {
    emit(const SearchInitial());
  }
}
