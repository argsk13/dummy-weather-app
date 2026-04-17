import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/constants/api_constants.dart';
import '../models/current_weather/current_weather.dart';
import '../models/daily_forecast/daily_forecast.dart';
import '../models/hourly_forecast/hourly_forecast.dart';
import '../models/weather_data/weather_data.dart';
import 'weather_repository.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  WeatherRepositoryImpl({required http.Client client}) : _client = client;

  final http.Client _client;

  @override
  Future<WeatherData> getWeather({
    required double latitude,
    required double longitude,
  }) async {
    final uri = Uri.parse(ApiConstants.weatherBaseUrl).replace(
      queryParameters: {
        'latitude': latitude.toString(),
        'longitude': longitude.toString(),
        'current': ApiConstants.currentParams.join(','),
        'hourly': ApiConstants.hourlyParams.join(','),
        'daily': ApiConstants.dailyParams.join(','),
        'timezone': 'auto',
        'forecast_days': ApiConstants.forecastDays.toString(),
      },
    );

    final response = await _client.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to fetch weather data: ${response.statusCode}');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return _parseWeatherData(json);
  }

  WeatherData _parseWeatherData(Map<String, dynamic> json) {
    final current = _parseCurrentWeather(json['current'] as Map<String, dynamic>);
    final hourly = _parseHourlyForecast(json['hourly'] as Map<String, dynamic>);
    final daily = _parseDailyForecast(json['daily'] as Map<String, dynamic>);

    return WeatherData(current: current, hourly: hourly, daily: daily);
  }

  CurrentWeather _parseCurrentWeather(Map<String, dynamic> data) {
    return CurrentWeather(
      temperature: (data['temperature_2m'] as num).toDouble(),
      apparentTemperature: (data['apparent_temperature'] as num).toDouble(),
      relativeHumidity: (data['relative_humidity_2m'] as num).toInt(),
      weatherCode: (data['weather_code'] as num).toInt(),
      pressureMsl: (data['pressure_msl'] as num).toDouble(),
      windSpeed: (data['wind_speed_10m'] as num).toDouble(),
      windDirection: (data['wind_direction_10m'] as num).toDouble(),
      uvIndex: (data['uv_index'] as num).toDouble(),
      visibility: (data['visibility'] as num).toDouble(),
      dewPoint: (data['dew_point_2m'] as num).toDouble(),
      time: DateTime.parse(data['time'] as String),
    );
  }

  List<HourlyForecast> _parseHourlyForecast(Map<String, dynamic> data) {
    final times = data['time'] as List<dynamic>;
    final temperatures = data['temperature_2m'] as List<dynamic>;
    final weatherCodes = data['weather_code'] as List<dynamic>;
    final precipProbs = data['precipitation_probability'] as List<dynamic>;

    // Return next 24 hours only
    final count = times.length < 24 ? times.length : 24;

    return List.generate(count, (i) {
      return HourlyForecast(
        time: DateTime.parse(times[i] as String),
        temperature: (temperatures[i] as num).toDouble(),
        weatherCode: (weatherCodes[i] as num).toInt(),
        precipitationProbability: (precipProbs[i] as num?)?.toInt() ?? 0,
      );
    });
  }

  List<DailyForecast> _parseDailyForecast(Map<String, dynamic> data) {
    final dates = data['time'] as List<dynamic>;
    final weatherCodes = data['weather_code'] as List<dynamic>;
    final maxTemps = data['temperature_2m_max'] as List<dynamic>;
    final minTemps = data['temperature_2m_min'] as List<dynamic>;
    final sunrises = data['sunrise'] as List<dynamic>;
    final sunsets = data['sunset'] as List<dynamic>;
    final precipProbs = data['precipitation_probability_max'] as List<dynamic>;
    final uvIndices = data['uv_index_max'] as List<dynamic>;

    return List.generate(dates.length, (i) {
      return DailyForecast(
        date: DateTime.parse(dates[i] as String),
        weatherCode: (weatherCodes[i] as num).toInt(),
        temperatureMax: (maxTemps[i] as num).toDouble(),
        temperatureMin: (minTemps[i] as num).toDouble(),
        sunrise: DateTime.parse(sunrises[i] as String),
        sunset: DateTime.parse(sunsets[i] as String),
        precipitationProbabilityMax: (precipProbs[i] as num?)?.toInt() ?? 0,
        uvIndexMax: (uvIndices[i] as num).toDouble(),
      );
    });
  }
}
