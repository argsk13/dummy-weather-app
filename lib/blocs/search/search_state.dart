import 'package:equatable/equatable.dart';

import '../../data/models/city/city.dart';

abstract class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object?> get props => [];
}

class SearchInitial extends SearchState {
  const SearchInitial();
}

class SearchLoading extends SearchState {
  const SearchLoading();
}

class SearchLoaded extends SearchState {
  const SearchLoaded({required this.results});

  final List<City> results;

  @override
  List<Object?> get props => [results];
}

class SearchError extends SearchState {
  const SearchError({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}
