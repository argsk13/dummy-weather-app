import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../blocs/settings/settings_cubit.dart';
import '../../../core/utils/unit_converters.dart';
import '../../../core/utils/weather_code_mapper.dart';
import '../../../data/models/hourly_forecast/hourly_forecast.dart';

class HourlyForecastRow extends StatelessWidget {
  const HourlyForecastRow({super.key, required this.hourly});

  final List<HourlyForecast> hourly;

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsCubit>().state;
    final timeFormat =
        settings.timeFormat == TimeFormat.h12 ? DateFormat('ha') : DateFormat('HH:mm');

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Prognoza godzinowa',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 120,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: hourly.length,
                separatorBuilder: (_, _) => const SizedBox(width: 16),
                itemBuilder: (context, index) {
                  final item = hourly[index];
                  final info = WeatherCodeMapper.fromCode(item.weatherCode);
                  final temp = _formatTemp(item.temperature, settings);

                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        index == 0 ? 'Teraz' : timeFormat.format(item.time),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 8),
                      Icon(info.icon, size: 24, color: Theme.of(context).colorScheme.primary),
                      const SizedBox(height: 8),
                      Text(
                        temp,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${item.precipitationProbability}%',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.blue,
                            ),
                      ),
                    ],
                  );
                },
              ),
            ),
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
