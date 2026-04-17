// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Settings _$SettingsFromJson(Map<String, dynamic> json) => _Settings(
  temperatureUnit:
      $enumDecodeNullable(_$TemperatureUnitEnumMap, json['temperatureUnit']) ??
      TemperatureUnit.celsius,
  windSpeedUnit:
      $enumDecodeNullable(_$WindSpeedUnitEnumMap, json['windSpeedUnit']) ??
      WindSpeedUnit.ms,
  pressureUnit:
      $enumDecodeNullable(_$PressureUnitEnumMap, json['pressureUnit']) ??
      PressureUnit.hpa,
  timeFormat:
      $enumDecodeNullable(_$TimeFormatEnumMap, json['timeFormat']) ??
      TimeFormat.h24,
  themeMode: json['themeMode'] == null
      ? ThemeMode.system
      : _themeModeFromJson(json['themeMode'] as String),
);

Map<String, dynamic> _$SettingsToJson(_Settings instance) => <String, dynamic>{
  'temperatureUnit': _$TemperatureUnitEnumMap[instance.temperatureUnit]!,
  'windSpeedUnit': _$WindSpeedUnitEnumMap[instance.windSpeedUnit]!,
  'pressureUnit': _$PressureUnitEnumMap[instance.pressureUnit]!,
  'timeFormat': _$TimeFormatEnumMap[instance.timeFormat]!,
  'themeMode': _themeModeToJson(instance.themeMode),
};

const _$TemperatureUnitEnumMap = {
  TemperatureUnit.celsius: 'celsius',
  TemperatureUnit.fahrenheit: 'fahrenheit',
};

const _$WindSpeedUnitEnumMap = {
  WindSpeedUnit.ms: 'ms',
  WindSpeedUnit.kmh: 'kmh',
  WindSpeedUnit.mph: 'mph',
};

const _$PressureUnitEnumMap = {
  PressureUnit.hpa: 'hpa',
  PressureUnit.mmhg: 'mmhg',
  PressureUnit.inhg: 'inhg',
};

const _$TimeFormatEnumMap = {TimeFormat.h24: 'h24', TimeFormat.h12: 'h12'};
