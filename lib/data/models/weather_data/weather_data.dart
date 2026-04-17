import 'package:freezed_annotation/freezed_annotation.dart';

import '../current_weather/current_weather.dart';
import '../daily_forecast/daily_forecast.dart';
import '../hourly_forecast/hourly_forecast.dart';

part 'weather_data.freezed.dart';
part 'weather_data.g.dart';

@freezed
abstract class WeatherData with _$WeatherData {
  const factory WeatherData({
    required CurrentWeather current,
    required List<HourlyForecast> hourly,
    required List<DailyForecast> daily,
  }) = _WeatherData;

  factory WeatherData.fromJson(Map<String, dynamic> json) =>
      _$WeatherDataFromJson(json);
}
