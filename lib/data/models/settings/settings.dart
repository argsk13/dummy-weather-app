import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings.freezed.dart';
part 'settings.g.dart';

enum TemperatureUnit { celsius, fahrenheit }

enum WindSpeedUnit { ms, kmh, mph }

enum PressureUnit { hpa, mmhg, inhg }

enum TimeFormat { h24, h12 }

@freezed
abstract class Settings with _$Settings {
  const factory Settings({
    @Default(TemperatureUnit.celsius) TemperatureUnit temperatureUnit,
    @Default(WindSpeedUnit.ms) WindSpeedUnit windSpeedUnit,
    @Default(PressureUnit.hpa) PressureUnit pressureUnit,
    @Default(TimeFormat.h24) TimeFormat timeFormat,
    @Default(ThemeMode.system) @JsonKey(fromJson: _themeModeFromJson, toJson: _themeModeToJson) ThemeMode themeMode,
  }) = _Settings;

  factory Settings.fromJson(Map<String, dynamic> json) =>
      _$SettingsFromJson(json);
}

ThemeMode _themeModeFromJson(String value) {
  switch (value) {
    case 'light':
      return ThemeMode.light;
    case 'dark':
      return ThemeMode.dark;
    default:
      return ThemeMode.system;
  }
}

String _themeModeToJson(ThemeMode mode) {
  switch (mode) {
    case ThemeMode.light:
      return 'light';
    case ThemeMode.dark:
      return 'dark';
    case ThemeMode.system:
      return 'system';
  }
}
