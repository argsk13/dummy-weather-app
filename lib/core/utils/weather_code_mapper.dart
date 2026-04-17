import 'package:flutter/material.dart';

class WeatherInfo {
  final String description;
  final IconData icon;

  const WeatherInfo(this.description, this.icon);
}

class WeatherCodeMapper {
  WeatherCodeMapper._();

  static WeatherInfo fromCode(int code) {
    return _map[code] ?? const WeatherInfo('Nieznana', Icons.help_outline);
  }

  static const Map<int, WeatherInfo> _map = {
    0: WeatherInfo('Bezchmurnie', Icons.wb_sunny),
    1: WeatherInfo('Głównie bezchmurnie', Icons.wb_sunny),
    2: WeatherInfo('Częściowe zachmurzenie', Icons.cloud_queue),
    3: WeatherInfo('Pochmurno', Icons.cloud),
    45: WeatherInfo('Mgła', Icons.foggy),
    48: WeatherInfo('Mgła szronowa', Icons.foggy),
    51: WeatherInfo('Lekka mżawka', Icons.grain),
    53: WeatherInfo('Umiarkowana mżawka', Icons.grain),
    55: WeatherInfo('Gęsta mżawka', Icons.grain),
    56: WeatherInfo('Marznąca mżawka', Icons.ac_unit),
    57: WeatherInfo('Gęsta marznąca mżawka', Icons.ac_unit),
    61: WeatherInfo('Lekki deszcz', Icons.water_drop),
    63: WeatherInfo('Umiarkowany deszcz', Icons.water_drop),
    65: WeatherInfo('Intensywny deszcz', Icons.water_drop),
    66: WeatherInfo('Marznący deszcz', Icons.ac_unit),
    67: WeatherInfo('Intensywny marznący deszcz', Icons.ac_unit),
    71: WeatherInfo('Lekki śnieg', Icons.ac_unit),
    73: WeatherInfo('Umiarkowany śnieg', Icons.ac_unit),
    75: WeatherInfo('Intensywny śnieg', Icons.ac_unit),
    77: WeatherInfo('Ziarna śniegu', Icons.ac_unit),
    80: WeatherInfo('Lekkie opady', Icons.umbrella),
    81: WeatherInfo('Umiarkowane opady', Icons.umbrella),
    82: WeatherInfo('Gwałtowne opady', Icons.umbrella),
    85: WeatherInfo('Lekkie opady śniegu', Icons.ac_unit),
    86: WeatherInfo('Intensywne opady śniegu', Icons.ac_unit),
    95: WeatherInfo('Burza', Icons.thunderstorm),
    96: WeatherInfo('Burza z gradem', Icons.thunderstorm),
    99: WeatherInfo('Burza z silnym gradem', Icons.thunderstorm),
  };
}
