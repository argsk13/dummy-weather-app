import 'package:freezed_annotation/freezed_annotation.dart';

part 'daily_forecast.freezed.dart';
part 'daily_forecast.g.dart';

@freezed
abstract class DailyForecast with _$DailyForecast {
  const factory DailyForecast({
    required DateTime date,
    required int weatherCode,
    required double temperatureMax,
    required double temperatureMin,
    required DateTime sunrise,
    required DateTime sunset,
    required int precipitationProbabilityMax,
    required double uvIndexMax,
  }) = _DailyForecast;

  factory DailyForecast.fromJson(Map<String, dynamic> json) =>
      _$DailyForecastFromJson(json);
}
