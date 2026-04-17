import '../models/weather_data/weather_data.dart';

abstract class WeatherRepository {
  Future<WeatherData> getWeather({
    required double latitude,
    required double longitude,
  });
}
