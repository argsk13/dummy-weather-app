class UnitConverters {
  UnitConverters._();

  // Temperature
  static double celsiusToFahrenheit(double c) => c * 9 / 5 + 32;
  static double fahrenheitToCelsius(double f) => (f - 32) * 5 / 9;

  // Wind speed (base: m/s)
  static double msToKmh(double ms) => ms * 3.6;
  static double msToMph(double ms) => ms * 2.23694;
  static double kmhToMs(double kmh) => kmh / 3.6;

  // Pressure (base: hPa)
  static double hpaToMmHg(double hpa) => hpa * 0.750062;
  static double hpaToInHg(double hpa) => hpa * 0.02953;
  static double mmHgToHpa(double mmhg) => mmhg / 0.750062;

  // Visibility (base: meters)
  static double metersToKm(double m) => m / 1000;
  static double metersToMiles(double m) => m / 1609.344;
}
