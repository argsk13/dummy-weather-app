import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/settings/settings.dart';
import '../../local/settings_storage.dart';

export '../../data/models/settings/settings.dart';

typedef SettingsState = Settings;

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit({required SettingsStorage storage})
      : _storage = storage,
        super(const Settings());

  final SettingsStorage _storage;

  void load() {
    emit(_storage.load());
  }

  Future<void> setTemperatureUnit(TemperatureUnit unit) async {
    final updated = state.copyWith(temperatureUnit: unit);
    await _storage.save(updated);
    emit(updated);
  }

  Future<void> setWindSpeedUnit(WindSpeedUnit unit) async {
    final updated = state.copyWith(windSpeedUnit: unit);
    await _storage.save(updated);
    emit(updated);
  }

  Future<void> setPressureUnit(PressureUnit unit) async {
    final updated = state.copyWith(pressureUnit: unit);
    await _storage.save(updated);
    emit(updated);
  }

  Future<void> setTimeFormat(TimeFormat format) async {
    final updated = state.copyWith(timeFormat: format);
    await _storage.save(updated);
    emit(updated);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    final updated = state.copyWith(themeMode: mode);
    await _storage.save(updated);
    emit(updated);
  }
}
