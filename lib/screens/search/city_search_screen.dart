import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../blocs/city/city_bloc.dart';
import '../../blocs/city/city_event.dart';
import '../../blocs/search/search_bloc.dart';
import '../../blocs/search/search_event.dart';
import '../../blocs/search/search_state.dart';
import '../../core/widgets/loading_indicator.dart';
import '../../data/repositories/geocoding_repository.dart';

class CitySearchScreen extends StatelessWidget {
  const CitySearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchBloc(
        repository: context.read<GeocodingRepository>(),
      ),
      child: const _CitySearchView(),
    );
  }
}

class _CitySearchView extends StatefulWidget {
  const _CitySearchView();

  @override
  State<_CitySearchView> createState() => _CitySearchViewState();
}

class _CitySearchViewState extends State<_CitySearchView> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Szukaj miasta...',
            border: InputBorder.none,
          ),
          onChanged: (query) {
            context.read<SearchBloc>().add(SearchCities(query: query));
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              _controller.clear();
              context.read<SearchBloc>().add(const ClearSearch());
            },
          ),
        ],
      ),
      body: BlocBuilder<SearchBloc, SearchState>(
        builder: (context, state) {
          if (state is SearchLoading) {
            return const LoadingIndicator();
          }

          if (state is SearchError) {
            return Center(child: Text(state.message));
          }

          if (state is SearchLoaded) {
            if (state.results.isEmpty) {
              return const Center(
                child: Text('Nie znaleziono wyników'),
              );
            }

            return ListView.builder(
              itemCount: state.results.length,
              itemBuilder: (context, index) {
                final city = state.results[index];
                final subtitle = [city.admin1, city.country]
                    .where((s) => s != null && s.isNotEmpty)
                    .join(', ');

                return ListTile(
                  leading: const Icon(Icons.location_city),
                  title: Text(city.name),
                  subtitle: subtitle.isNotEmpty ? Text(subtitle) : null,
                  onTap: () {
                    context.read<CityBloc>().add(AddCity(city: city));
                    Navigator.pop(context);
                  },
                );
              },
            );
          }

          // SearchInitial
          return const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.search, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text('Wpisz nazwę miasta', style: TextStyle(color: Colors.grey)),
              ],
            ),
          );
        },
      ),
    );
  }
}
