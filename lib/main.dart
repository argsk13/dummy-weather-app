import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'blocs/city/city_bloc.dart';
import 'blocs/city/city_event.dart';
import 'blocs/settings/settings_cubit.dart';
import 'blocs/weather/weather_bloc.dart';
import 'data/repositories/geocoding_repository.dart';
import 'data/repositories/geocoding_repository_impl.dart';
import 'data/repositories/weather_repository_impl.dart';
import 'local/city_storage.dart';
import 'local/settings_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('pl_PL');

  final prefs = await SharedPreferences.getInstance();
  final httpClient = http.Client();

  final weatherRepository = WeatherRepositoryImpl(client: httpClient);
  final geocodingRepository = GeocodingRepositoryImpl(client: httpClient);
  final settingsStorage = SettingsStorage(prefs: prefs);
  final cityStorage = CityStorage(prefs: prefs);

  final settingsCubit = SettingsCubit(storage: settingsStorage);
  final cityBloc = CityBloc(storage: cityStorage);
  final weatherBloc = WeatherBloc(repository: weatherRepository);

  // Load saved data
  cityBloc.add(const LoadCities());
  settingsCubit.load();

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: weatherRepository),
        RepositoryProvider<GeocodingRepository>.value(value: geocodingRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider.value(value: settingsCubit),
          BlocProvider.value(value: cityBloc),
          BlocProvider.value(value: weatherBloc),
        ],
        child: const WeatherApp(),
      ),
    ),
  );
}
