import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../blocs/settings/settings_cubit.dart';
import '../../../core/utils/unit_converters.dart';
import '../../../core/utils/weather_code_mapper.dart';
import '../../../data/models/current_weather/current_weather.dart';

class CurrentWeatherCard extends StatelessWidget {
  const CurrentWeatherCard({super.key, required this.current});

  final CurrentWeather current;

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsCubit>().state;
    final weatherInfo = WeatherCodeMapper.fromCode(current.weatherCode);
    final temp = _formatTemp(current.temperature, settings);
    final feelsLike = _formatTemp(current.apparentTemperature, settings);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Icon(weatherInfo.icon, size: 64, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 8),
            Text(
              temp,
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              weatherInfo.description,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Odczuwalna: $feelsLike',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTemp(double celsius, Settings settings) {
    if (settings.temperatureUnit == TemperatureUnit.fahrenheit) {
      return '${UnitConverters.celsiusToFahrenheit(celsius).round()}°F';
    }
    return '${celsius.round()}°C';
  }
}
