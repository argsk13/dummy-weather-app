import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants/app_constants.dart';
import '../../data/models/city/city.dart';
import '../../local/city_storage.dart';
import 'city_event.dart';
import 'city_state.dart';

class CityBloc extends Bloc<CityEvent, CityState> {
  CityBloc({required CityStorage storage})
      : _storage = storage,
        super(const CityState()) {
    on<LoadCities>(_onLoadCities);
    on<AddCity>(_onAddCity);
    on<RemoveCity>(_onRemoveCity);
    on<SelectCity>(_onSelectCity);
    on<ReorderCities>(_onReorderCities);
  }

  final CityStorage _storage;

  void _onLoadCities(LoadCities event, Emitter<CityState> emit) {
    var cities = _storage.load();
    if (cities.isEmpty) {
      cities = [
        const City(
          name: AppConstants.defaultCityName,
          latitude: AppConstants.defaultLatitude,
          longitude: AppConstants.defaultLongitude,
          country: 'Polska',
          timezone: AppConstants.defaultTimezone,
        ),
      ];
      _storage.save(cities);
    }
    emit(CityState(cities: cities, selectedIndex: 0));
  }

  Future<void> _onAddCity(AddCity event, Emitter<CityState> emit) async {
    final cities = [...state.cities, event.city];
    await _storage.save(cities);
    emit(state.copyWith(cities: cities, selectedIndex: cities.length - 1));
  }

  Future<void> _onRemoveCity(RemoveCity event, Emitter<CityState> emit) async {
    if (state.cities.length <= 1) return;

    final cities = [...state.cities]..removeAt(event.index);
    var selectedIndex = state.selectedIndex;
    if (selectedIndex >= cities.length) {
      selectedIndex = cities.length - 1;
    }
    await _storage.save(cities);
    emit(state.copyWith(cities: cities, selectedIndex: selectedIndex));
  }

  void _onSelectCity(SelectCity event, Emitter<CityState> emit) {
    if (event.index >= 0 && event.index < state.cities.length) {
      emit(state.copyWith(selectedIndex: event.index));
    }
  }

  Future<void> _onReorderCities(
    ReorderCities event,
    Emitter<CityState> emit,
  ) async {
    final cities = [...state.cities];
    var newIndex = event.newIndex;
    if (event.oldIndex < newIndex) newIndex--;

    final city = cities.removeAt(event.oldIndex);
    cities.insert(newIndex, city);

    var selectedIndex = state.selectedIndex;
    if (state.selectedIndex == event.oldIndex) {
      selectedIndex = newIndex;
    }

    await _storage.save(cities);
    emit(state.copyWith(cities: cities, selectedIndex: selectedIndex));
  }
}
