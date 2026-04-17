import 'package:equatable/equatable.dart';

import '../../data/models/city/city.dart';

class CityState extends Equatable {
  const CityState({
    this.cities = const [],
    this.selectedIndex = 0,
  });

  final List<City> cities;
  final int selectedIndex;

  City? get selectedCity =>
      cities.isNotEmpty && selectedIndex < cities.length
          ? cities[selectedIndex]
          : null;

  CityState copyWith({
    List<City>? cities,
    int? selectedIndex,
  }) {
    return CityState(
      cities: cities ?? this.cities,
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }

  @override
  List<Object?> get props => [cities, selectedIndex];
}
