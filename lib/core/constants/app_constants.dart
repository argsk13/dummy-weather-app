class AppConstants {
  AppConstants._();

  // Default city: Warsaw
  static const String defaultCityName = 'Warszawa';
  static const double defaultLatitude = 52.2297;
  static const double defaultLongitude = 21.0122;
  static const String defaultTimezone = 'Europe/Warsaw';

  // Search debounce
  static const Duration searchDebounce = Duration(milliseconds: 300);
}
