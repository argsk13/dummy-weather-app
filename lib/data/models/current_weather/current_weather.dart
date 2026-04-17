import 'package:freezed_annotation/freezed_annotation.dart';

part 'current_weather.freezed.dart';
part 'current_weather.g.dart';

@freezed
abstract class CurrentWeather with _$CurrentWeather {
  const factory CurrentWeather({
    required double temperature,
    required double apparentTemperature,
    required int relativeHumidity,
    required int weatherCode,
    required double pressureMsl,
    required double windSpeed,
    required double windDirection,
    required double uvIndex,
    required double visibility,
    required double dewPoint,
    required DateTime time,
  }) = _CurrentWeather;

  factory CurrentWeather.fromJson(Map<String, dynamic> json) =>
      _$CurrentWeatherFromJson(json);
}
