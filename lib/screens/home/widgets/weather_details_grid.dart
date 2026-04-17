import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../blocs/settings/settings_cubit.dart';
import '../../../core/utils/unit_converters.dart';
import '../../../data/models/current_weather/current_weather.dart';

class WeatherDetailsGrid extends StatelessWidget {
  const WeatherDetailsGrid({super.key, required this.current});

  final CurrentWeather current;

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsCubit>().state;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Szczegóły',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              children: [
                _DetailTile(
                  icon: Icons.water_drop,
                  label: 'Wilgotność',
                  value: '${current.relativeHumidity}%',
                ),
                _DetailTile(
                  icon: Icons.compress,
                  label: 'Ciśnienie',
                  value: _formatPressure(current.pressureMsl, settings),
                ),
                _DetailTile(
                  icon: Icons.air,
                  label: 'Wiatr',
                  value: _formatWind(current.windSpeed, settings),
                ),
                _DetailTile(
                  icon: Icons.wb_sunny_outlined,
                  label: 'UV',
                  value: current.uvIndex.toStringAsFixed(1),
                ),
                _DetailTile(
                  icon: Icons.visibility,
                  label: 'Widoczność',
                  value: _formatVisibility(current.visibility),
                ),
                _DetailTile(
                  icon: Icons.thermostat,
                  label: 'Punkt rosy',
                  value: _formatTemp(current.dewPoint, settings),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatPressure(double hpa, Settings settings) {
    switch (settings.pressureUnit) {
      case PressureUnit.mmhg:
        return '${UnitConverters.hpaToMmHg(hpa).round()} mmHg';
      case PressureUnit.inhg:
        return '${UnitConverters.hpaToInHg(hpa).toStringAsFixed(2)} inHg';
      case PressureUnit.hpa:
        return '${hpa.round()} hPa';
    }
  }

  String _formatWind(double ms, Settings settings) {
    switch (settings.windSpeedUnit) {
      case WindSpeedUnit.kmh:
        return '${UnitConverters.msToKmh(ms).round()} km/h';
      case WindSpeedUnit.mph:
        return '${UnitConverters.msToMph(ms).round()} mph';
      case WindSpeedUnit.ms:
        return '${ms.toStringAsFixed(1)} m/s';
    }
  }

  String _formatVisibility(double meters) {
    if (meters >= 1000) {
      return '${UnitConverters.metersToKm(meters).toStringAsFixed(1)} km';
    }
    return '${meters.round()} m';
  }

  String _formatTemp(double celsius, Settings settings) {
    if (settings.temperatureUnit == TemperatureUnit.fahrenheit) {
      return '${UnitConverters.celsiusToFahrenheit(celsius).round()}°F';
    }
    return '${celsius.round()}°C';
  }
}

class _DetailTile extends StatelessWidget {
  const _DetailTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
      ],
    );
  }
}
