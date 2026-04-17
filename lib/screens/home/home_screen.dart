import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../blocs/city/city_bloc.dart';
import '../../blocs/city/city_event.dart';
import '../../blocs/city/city_state.dart';
import '../../blocs/weather/weather_bloc.dart';
import '../../blocs/weather/weather_event.dart';
import '../../blocs/weather/weather_state.dart';
import '../../core/widgets/error_display.dart';
import '../../core/widgets/loading_indicator.dart';
import '../city_manager/city_manager_screen.dart';
import '../map/weather_map_screen.dart';
import '../search/city_search_screen.dart';
import '../settings/settings_screen.dart';
import 'widgets/current_weather_card.dart';
import 'widgets/daily_forecast_list.dart';
import 'widgets/hourly_forecast_row.dart';
import 'widgets/sun_moon_card.dart';
import 'widgets/weather_details_grid.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    // Listen for city changes and fetch weather
    final cityState = context.read<CityBloc>().state;
    if (cityState.selectedCity != null) {
      _fetchWeatherForCity(cityState);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _fetchWeatherForCity(CityState cityState) {
    final city = cityState.selectedCity;
    if (city != null) {
      context.read<WeatherBloc>().add(
            FetchWeather(latitude: city.latitude, longitude: city.longitude),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CityBloc, CityState>(
      listener: (context, cityState) {
        _fetchWeatherForCity(cityState);
        if (_pageController.hasClients &&
            _pageController.page?.round() != cityState.selectedIndex) {
          _pageController.animateToPage(
            cityState.selectedIndex,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        }
      },
      child: BlocBuilder<CityBloc, CityState>(
        builder: (context, cityState) {
          return Scaffold(
            appBar: AppBar(
              title: Text(cityState.selectedCity?.name ?? 'Pogoda'),
              actions: [
                IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CitySearchScreen(),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.map_outlined),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const WeatherMapScreen(),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.list),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CityManagerScreen(),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.settings),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SettingsScreen(),
                    ),
                  ),
                ),
              ],
            ),
            body: cityState.cities.isEmpty
                ? const LoadingIndicator(message: 'Ładowanie miast...')
                : PageView.builder(
                    controller: _pageController,
                    itemCount: cityState.cities.length,
                    onPageChanged: (index) {
                      context.read<CityBloc>().add(SelectCity(index: index));
                    },
                    itemBuilder: (context, index) {
                      return _WeatherContent(cityIndex: index);
                    },
                  ),
          );
        },
      ),
    );
  }
}

class _WeatherContent extends StatelessWidget {
  const _WeatherContent({required this.cityIndex});

  final int cityIndex;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WeatherBloc, WeatherState>(
      builder: (context, state) {
        if (state is WeatherLoading || state is WeatherInitial) {
          return const LoadingIndicator(message: 'Pobieranie pogody...');
        }

        if (state is WeatherError) {
          return ErrorDisplay(
            message: state.message,
            onRetry: () {
              context.read<WeatherBloc>().add(const RefreshWeather());
            },
          );
        }

        if (state is WeatherLoaded) {
          final data = state.data;
          return RefreshIndicator(
            onRefresh: () async {
              context.read<WeatherBloc>().add(const RefreshWeather());
              // Wait for state change
              await context.read<WeatherBloc>().stream.firstWhere(
                    (s) => s is WeatherLoaded || s is WeatherError,
                  );
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CurrentWeatherCard(current: data.current),
                  const SizedBox(height: 16),
                  WeatherDetailsGrid(current: data.current),
                  const SizedBox(height: 16),
                  HourlyForecastRow(hourly: data.hourly),
                  const SizedBox(height: 16),
                  DailyForecastList(daily: data.daily),
                  const SizedBox(height: 16),
                  if (data.daily.isNotEmpty)
                    SunMoonCard(today: data.daily.first),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
