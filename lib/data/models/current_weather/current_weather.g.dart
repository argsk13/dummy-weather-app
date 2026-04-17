// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_weather.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CurrentWeather _$CurrentWeatherFromJson(Map<String, dynamic> json) =>
    _CurrentWeather(
      temperature: (json['temperature'] as num).toDouble(),
      apparentTemperature: (json['apparentTemperature'] as num).toDouble(),
      relativeHumidity: (json['relativeHumidity'] as num).toInt(),
      weatherCode: (json['weatherCode'] as num).toInt(),
      pressureMsl: (json['pressureMsl'] as num).toDouble(),
      windSpeed: (json['windSpeed'] as num).toDouble(),
      windDirection: (json['windDirection'] as num).toDouble(),
      uvIndex: (json['uvIndex'] as num).toDouble(),
      visibility: (json['visibility'] as num).toDouble(),
      dewPoint: (json['dewPoint'] as num).toDouble(),
      time: DateTime.parse(json['time'] as String),
    );

Map<String, dynamic> _$CurrentWeatherToJson(_CurrentWeather instance) =>
    <String, dynamic>{
      'temperature': instance.temperature,
      'apparentTemperature': instance.apparentTemperature,
      'relativeHumidity': instance.relativeHumidity,
      'weatherCode': instance.weatherCode,
      'pressureMsl': instance.pressureMsl,
      'windSpeed': instance.windSpeed,
      'windDirection': instance.windDirection,
      'uvIndex': instance.uvIndex,
      'visibility': instance.visibility,
      'dewPoint': instance.dewPoint,
      'time': instance.time.toIso8601String(),
    };
