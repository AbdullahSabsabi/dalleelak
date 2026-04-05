import 'package:daleelak/features/places/domain/models/place.dart';

abstract class PlaceRepository {
  Future<List<Place>> getAllPlaces();
  Future<Place?> getPlaceById(String id);

  Future<List<Place>> getPlacesByCity(String city);

  Future<List<Place>> getNearbyPlaces({
    required double latitude,
    required double longitude,
    double radiusInKm,
  });

  Future<Place> addPlace(Place place);

  Future<Place> updatePlace(Place place);

  Future<void> deletePlace(String id);
}
