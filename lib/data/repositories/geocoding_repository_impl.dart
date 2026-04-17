import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/constants/api_constants.dart';
import '../models/city/city.dart';
import 'geocoding_repository.dart';

class GeocodingRepositoryImpl implements GeocodingRepository {
  GeocodingRepositoryImpl({required http.Client client}) : _client = client;

  final http.Client _client;

  @override
  Future<List<City>> searchCities(String query) async {
    if (query.trim().isEmpty) return [];

    final uri = Uri.parse(ApiConstants.geocodingBaseUrl).replace(
      queryParameters: {
        'name': query,
        'count': ApiConstants.geocodingResultCount.toString(),
        'language': 'pl',
        'format': 'json',
      },
    );

    final response = await _client.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to search cities: ${response.statusCode}');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final results = json['results'] as List<dynamic>?;

    if (results == null) return [];

    return results.map((item) {
      final data = item as Map<String, dynamic>;
      return City(
        name: data['name'] as String,
        latitude: (data['latitude'] as num).toDouble(),
        longitude: (data['longitude'] as num).toDouble(),
        country: data['country'] as String?,
        admin1: data['admin1'] as String?,
        timezone: data['timezone'] as String?,
      );
    }).toList();
  }
}
