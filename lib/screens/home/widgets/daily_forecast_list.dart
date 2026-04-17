import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../blocs/settings/settings_cubit.dart';
import '../../../core/utils/unit_converters.dart';
import '../../../core/utils/weather_code_mapper.dart';
import '../../../data/models/daily_forecast/daily_forecast.dart';

class DailyForecastList extends StatelessWidget {
  const DailyForecastList({super.key, required this.daily});

  final List<DailyForecast> daily;

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsCubit>().state;

    // Find global min/max for temperature bar scaling
    final allMin = daily.map((d) => d.temperatureMin).reduce((a, b) => a < b ? a : b);
    final allMax = daily.map((d) => d.temperatureMax).reduce((a, b) => a > b ? a : b);
    final range = allMax - allMin;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Prognoza 10-dniowa',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            ...daily.asMap().entries.map((entry) {
              final index = entry.key;
              final day = entry.value;
              final info = WeatherCodeMapper.fromCode(day.weatherCode);
              final dayName = index == 0
                  ? 'Dziś'
                  : DateFormat('EEEE', 'pl_PL').format(day.date);

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    SizedBox(
                      width: 80,
                      child: Text(
                        dayName,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    Icon(info.icon, size: 20, color: Theme.of(context).colorScheme.primary),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 32,
                      child: Text(
                        '${day.precipitationProbabilityMax}%',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.blue,
                            ),
                      ),
                    ),
                    SizedBox(
                      width: 36,
                      child: Text(
                        _formatTemp(day.temperatureMin, settings),
                        textAlign: TextAlign.right,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _TemperatureBar(
                        min: day.temperatureMin,
                        max: day.temperatureMax,
                        globalMin: allMin,
                        range: range,
                      ),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 36,
                      child: Text(
                        _formatTemp(day.temperatureMax, settings),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  String _formatTemp(double celsius, Settings settings) {
    if (settings.temperatureUnit == TemperatureUnit.fahrenheit) {
      return '${UnitConverters.celsiusToFahrenheit(celsius).round()}°';
    }
    return '${celsius.round()}°';
  }
}

class _TemperatureBar extends StatelessWidget {
  const _TemperatureBar({
    required this.min,
    required this.max,
    required this.globalMin,
    required this.range,
  });

  final double min;
  final double max;
  final double globalMin;
  final double range;

  @override
  Widget build(BuildContext context) {
    final startFraction = range > 0 ? (min - globalMin) / range : 0.0;
    final endFraction = range > 0 ? (max - globalMin) / range : 1.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final left = startFraction * width;
        final barWidth = (endFraction - startFraction) * width;

        return SizedBox(
          height: 6,
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              Positioned(
                left: left,
                child: Container(
                  width: barWidth.clamp(4, width),
                  height: 6,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.blue, Colors.orange],
                    ),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
