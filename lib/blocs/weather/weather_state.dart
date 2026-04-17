import 'package:equatable/equatable.dart';

import '../../data/models/weather_data/weather_data.dart';

abstract class WeatherState extends Equatable {
  const WeatherState();

  @override
  List<Object?> get props => [];
}

class WeatherInitial extends WeatherState {
  const WeatherInitial();
}

class WeatherLoading extends WeatherState {
  const WeatherLoading();
}

class WeatherLoaded extends WeatherState {
  const WeatherLoaded({required this.data});

  final WeatherData data;

  @override
  List<Object?> get props => [data];
}

class WeatherError extends WeatherState {
  const WeatherError({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}
