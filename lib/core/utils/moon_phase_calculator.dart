import 'package:flutter/material.dart';

class MoonPhaseInfo {
  final String name;
  final IconData icon;
  final double phase; // 0.0 - 1.0

  const MoonPhaseInfo({
    required this.name,
    required this.icon,
    required this.phase,
  });
}

class MoonPhaseCalculator {
  MoonPhaseCalculator._();

  /// Calculates moon phase for a given date.
  /// Uses a simplified algorithm based on known new moon reference date.
  static MoonPhaseInfo calculate(DateTime date) {
    // Reference new moon: January 6, 2000 18:14 UTC
    const referenceNewMoon = 2451550.1;
    const synodicMonth = 29.53058770576;

    // Convert date to Julian Day Number
    final jdn = _toJulianDay(date);
    final daysSinceNew = jdn - referenceNewMoon;
    final cycles = daysSinceNew / synodicMonth;
    final phase = cycles - cycles.floor(); // 0.0 to 1.0

    return MoonPhaseInfo(
      name: _phaseName(phase),
      icon: _phaseIcon(phase),
      phase: phase,
    );
  }

  static double _toJulianDay(DateTime date) {
    final y = date.year;
    final m = date.month;
    final d = date.day + date.hour / 24.0;

    int a = (14 - m) ~/ 12;
    int y1 = y + 4800 - a;
    int m1 = m + 12 * a - 3;

    return d +
        (153 * m1 + 2) ~/ 5 +
        365 * y1 +
        y1 ~/ 4 -
        y1 ~/ 100 +
        y1 ~/ 400 -
        32045;
  }

  static String _phaseName(double phase) {
    if (phase < 0.0625) return 'Nów';
    if (phase < 0.1875) return 'Przybywający sierp';
    if (phase < 0.3125) return 'Pierwsza kwadra';
    if (phase < 0.4375) return 'Przybywający garb';
    if (phase < 0.5625) return 'Pełnia';
    if (phase < 0.6875) return 'Ubywający garb';
    if (phase < 0.8125) return 'Ostatnia kwadra';
    if (phase < 0.9375) return 'Ubywający sierp';
    return 'Nów';
  }

  static IconData _phaseIcon(double phase) {
    if (phase < 0.125) return Icons.dark_mode_outlined;
    if (phase < 0.375) return Icons.nightlight_round;
    if (phase < 0.625) return Icons.circle;
    if (phase < 0.875) return Icons.nightlight;
    return Icons.dark_mode_outlined;
  }
}
