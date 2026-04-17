import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../blocs/settings/settings_cubit.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ustawienia')),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, settings) {
          final cubit = context.read<SettingsCubit>();

          return ListView(
            children: [
              _SectionHeader('Jednostki'),
              _RadioGroup<TemperatureUnit>(
                title: 'Temperatura',
                value: settings.temperatureUnit,
                items: const {
                  TemperatureUnit.celsius: '°C (Celsius)',
                  TemperatureUnit.fahrenheit: '°F (Fahrenheit)',
                },
                onChanged: cubit.setTemperatureUnit,
              ),
              _RadioGroup<WindSpeedUnit>(
                title: 'Prędkość wiatru',
                value: settings.windSpeedUnit,
                items: const {
                  WindSpeedUnit.ms: 'm/s',
                  WindSpeedUnit.kmh: 'km/h',
                  WindSpeedUnit.mph: 'mph',
                },
                onChanged: cubit.setWindSpeedUnit,
              ),
              _RadioGroup<PressureUnit>(
                title: 'Ciśnienie',
                value: settings.pressureUnit,
                items: const {
                  PressureUnit.hpa: 'hPa',
                  PressureUnit.mmhg: 'mmHg',
                  PressureUnit.inhg: 'inHg',
                },
                onChanged: cubit.setPressureUnit,
              ),
              _RadioGroup<TimeFormat>(
                title: 'Format czasu',
                value: settings.timeFormat,
                items: const {
                  TimeFormat.h24: '24-godzinny',
                  TimeFormat.h12: '12-godzinny',
                },
                onChanged: cubit.setTimeFormat,
              ),
              const Divider(),
              _SectionHeader('Wygląd'),
              _RadioGroup<ThemeMode>(
                title: 'Motyw',
                value: settings.themeMode,
                items: const {
                  ThemeMode.system: 'Systemowy',
                  ThemeMode.light: 'Jasny',
                  ThemeMode.dark: 'Ciemny',
                },
                onChanged: cubit.setThemeMode,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
      ),
    );
  }
}

class _RadioGroup<T> extends StatelessWidget {
  const _RadioGroup({
    required this.title,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String title;
  final T value;
  final Map<T, String> items;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: Text(title),
      subtitle: Text(items[value] ?? ''),
      children: [
        RadioGroup<T>(
          groupValue: value,
          onChanged: (v) { if (v != null) onChanged(v); },
          child: Column(
            children: items.entries.map((entry) {
              return RadioListTile<T>(
                title: Text(entry.value),
                value: entry.key,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
