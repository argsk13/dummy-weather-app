class ApiConstants {
  ApiConstants._();

  static const String weatherBaseUrl = 'https://api.open-meteo.com/v1/forecast';
  static const String geocodingBaseUrl = 'https://geocoding-api.open-meteo.com/v1/search';

  static const List<String> currentParams = [
    'temperature_2m',
    'relative_humidity_2m',
    'apparent_temperature',
    'weather_code',
    'pressure_msl',
    'wind_speed_10m',
    'wind_direction_10m',
    'uv_index',
    'visibility',
    'dew_point_2m',
  ];

  static const List<String> hourlyParams = [
    'temperature_2m',
    'weather_code',
    'precipitation_probability',
  ];

  static const List<String> dailyParams = [
    'weather_code',
    'temperature_2m_max',
    'temperature_2m_min',
    'sunrise',
    'sunset',
    'precipitation_probability_max',
    'uv_index_max',
  ];

  static const int forecastDays = 10;
  static const int geocodingResultCount = 10;
}
