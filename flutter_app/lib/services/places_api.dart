import '../data/places_data.dart';
import '../models/place.dart';

class PlacesApi {
  const PlacesApi._();

  static Future<List<Place>> getPlaces() async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return placesData;
  }

  static Future<List<Place>> getPlacesByCategory(String category) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return placesData
        .where(
          (place) => place.category.toLowerCase() == category.toLowerCase(),
        )
        .toList();
  }

  static Future<Place?> getPlaceById(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    try {
      return placesData.firstWhere((place) => place.id == id);
    } catch (_) {
      return null;
    }
  }
}
