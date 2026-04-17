import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../blocs/city/city_bloc.dart';
import '../../blocs/city/city_event.dart';
import '../../blocs/city/city_state.dart';
import '../search/city_search_screen.dart';

class CityManagerScreen extends StatelessWidget {
  const CityManagerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Zarządzaj miastami')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CitySearchScreen()),
        ),
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<CityBloc, CityState>(
        builder: (context, state) {
          if (state.cities.isEmpty) {
            return const Center(child: Text('Brak zapisanych miast'));
          }

          return ReorderableListView.builder(
            itemCount: state.cities.length,
            onReorder: (oldIndex, newIndex) {
              context.read<CityBloc>().add(
                    ReorderCities(oldIndex: oldIndex, newIndex: newIndex),
                  );
            },
            itemBuilder: (context, index) {
              final city = state.cities[index];
              final isSelected = index == state.selectedIndex;

              return Dismissible(
                key: ValueKey('${city.name}_${city.latitude}_${city.longitude}'),
                direction: state.cities.length > 1
                    ? DismissDirection.endToStart
                    : DismissDirection.none,
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 16),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (_) {
                  context.read<CityBloc>().add(RemoveCity(index: index));
                },
                child: ListTile(
                  leading: Icon(
                    city.isCurrentLocation ? Icons.my_location : Icons.location_city,
                    color: isSelected ? Theme.of(context).colorScheme.primary : null,
                  ),
                  title: Text(
                    city.name,
                    style: TextStyle(
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  subtitle: Text(
                    [city.admin1, city.country]
                        .where((s) => s != null && s.isNotEmpty)
                        .join(', '),
                  ),
                  trailing: const Icon(Icons.drag_handle),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
