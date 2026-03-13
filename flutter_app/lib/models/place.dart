typedef Category = String;

class Place {
  const Place({
    required this.id,
    required this.name,
    required this.category,
    required this.shortDescription,
    required this.history,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.images,
    required this.rating,
    required this.recommendedTime,
    this.clothingAdvice = '',
    this.budget = '',
    this.transportOptions = const <String>[],
    this.routeInfo = '',
    this.stayOptions = const <String>[],
    this.foodPlaces = const <String>[],
    this.breakfastSuggestions = const <String>[],
    this.lunchSuggestions = const <String>[],
    this.dinnerSuggestions = const <String>[],
    this.distance = '',
    this.etiquette = '',
    this.activities = const <String>[],
    this.contactPerson = '',
    this.contactInfo = '',
    this.essentials = const <String>[],
    this.bestSeason = '',
    this.gallery = const <String>[],
    this.mapInfo = '',
  });

  final String id;
  final String name;
  final Category category;
  final String shortDescription;
  final String history;
  final double latitude;
  final double longitude;
  final String address;
  final List<String> images;
  final double rating;
  final String recommendedTime;
  final String clothingAdvice;
  final String budget;
  final List<String> transportOptions;
  final String routeInfo;
  final List<String> stayOptions;
  final List<String> foodPlaces;
  final List<String> breakfastSuggestions;
  final List<String> lunchSuggestions;
  final List<String> dinnerSuggestions;
  final String distance;
  final String etiquette;
  final List<String> activities;
  final String contactPerson;
  final String contactInfo;
  final List<String> essentials;
  final String bestSeason;
  final List<String> gallery;
  final String mapInfo;
}
