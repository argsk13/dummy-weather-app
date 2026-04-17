import 'package:freezed_annotation/freezed_annotation.dart';

part 'city.freezed.dart';
part 'city.g.dart';

@freezed
abstract class City with _$City {
  const factory City({
    required String name,
    required double latitude,
    required double longitude,
    String? country,
    String? admin1,
    String? timezone,
    @Default(false) bool isCurrentLocation,
  }) = _City;

  factory City.fromJson(Map<String, dynamic> json) => _$CityFromJson(json);
}
