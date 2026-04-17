import '../models/city/city.dart';

abstract class GeocodingRepository {
  Future<List<City>> searchCities(String query);
}
