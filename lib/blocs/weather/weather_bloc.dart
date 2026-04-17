import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/weather_repository.dart';
import 'weather_event.dart';
import 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  WeatherBloc({required WeatherRepository repository})
      : _repository = repository,
        super(const WeatherInitial()) {
    on<FetchWeather>(_onFetchWeather);
    on<RefreshWeather>(_onRefreshWeather);
  }

  final WeatherRepository _repository;
  double? _lastLatitude;
  double? _lastLongitude;

  Future<void> _onFetchWeather(
    FetchWeather event,
    Emitter<WeatherState> emit,
  ) async {
    _lastLatitude = event.latitude;
    _lastLongitude = event.longitude;

    emit(const WeatherLoading());

    try {
      final data = await _repository.getWeather(
        latitude: event.latitude,
        longitude: event.longitude,
      );
      emit(WeatherLoaded(data: data));
    } catch (e) {
      emit(WeatherError(message: e.toString()));
    }
  }

  Future<void> _onRefreshWeather(
    RefreshWeather event,
    Emitter<WeatherState> emit,
  ) async {
    if (_lastLatitude == null || _lastLongitude == null) return;

    try {
      final data = await _repository.getWeather(
        latitude: _lastLatitude!,
        longitude: _lastLongitude!,
      );
      emit(WeatherLoaded(data: data));
    } catch (e) {
      emit(WeatherError(message: e.toString()));
    }
  }
}
