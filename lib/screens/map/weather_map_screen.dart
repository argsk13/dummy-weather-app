import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../blocs/city/city_bloc.dart';
import '../../blocs/city/city_state.dart';

class WeatherMapScreen extends StatelessWidget {
  const WeatherMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mapa pogodowa')),
      body: BlocBuilder<CityBloc, CityState>(
        builder: (context, state) {
          final city = state.selectedCity;
          if (city == null) {
            return const Center(child: Text('Wybierz miasto'));
          }

          final center = LatLng(city.latitude, city.longitude);

          return FlutterMap(
            options: MapOptions(
              initialCenter: center,
              initialZoom: 10,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.dummy_weather_app',
              ),
              MarkerLayer(
                markers: state.cities.map((c) {
                  return Marker(
                    point: LatLng(c.latitude, c.longitude),
                    width: 100,
                    height: 40,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        c.name,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          );
        },
      ),
    );
  }
}
