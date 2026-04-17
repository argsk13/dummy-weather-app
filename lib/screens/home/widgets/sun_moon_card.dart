import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../blocs/settings/settings_cubit.dart';
import '../../../core/utils/moon_phase_calculator.dart';
import '../../../data/models/daily_forecast/daily_forecast.dart';

class SunMoonCard extends StatelessWidget {
  const SunMoonCard({super.key, required this.today});

  final DailyForecast today;

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsCubit>().state;
    final timeFormat =
        settings.timeFormat == TimeFormat.h12 ? DateFormat('h:mm a') : DateFormat('HH:mm');
    final moonPhase = MoonPhaseCalculator.calculate(today.date);

    final dayLength = today.sunset.difference(today.sunrise);
    final hours = dayLength.inHours;
    final minutes = dayLength.inMinutes % 60;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Słońce i Księżyc',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _InfoColumn(
                    icon: Icons.wb_sunny,
                    iconColor: Colors.orange,
                    label: 'Wschód',
                    value: timeFormat.format(today.sunrise),
                  ),
                ),
                Expanded(
                  child: _InfoColumn(
                    icon: Icons.wb_twilight,
                    iconColor: Colors.deepOrange,
                    label: 'Zachód',
                    value: timeFormat.format(today.sunset),
                  ),
                ),
                Expanded(
                  child: _InfoColumn(
                    icon: Icons.schedule,
                    iconColor: Theme.of(context).colorScheme.primary,
                    label: 'Długość dnia',
                    value: '${hours}h ${minutes}m',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(moonPhase.icon, size: 24, color: Colors.blueGrey),
                const SizedBox(width: 12),
                Text(
                  moonPhase.name,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoColumn extends StatelessWidget {
  const _InfoColumn({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: iconColor, size: 28),
        const SizedBox(height: 8),
        Text(value, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
