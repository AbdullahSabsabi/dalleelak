import 'package:daleelak/features/places/data/repo/place_repo.dart';
import 'package:daleelak/features/places/domain/models/place.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PlaceRepositoryImpl implements PlaceRepository {
  final SupabaseClient _supabase;

  PlaceRepositoryImpl(this._supabase);

  @override
  Future<List<Place>> getAllPlaces() async {
    final response = await _supabase
        .from('places')
        .select()
        .order('created_at', ascending: false);

    final data = List<Map<String, dynamic>>.from(response);

    return data.map((json) => Place.fromJson(json)).toList();
  }

  @override
  Future<Place?> getPlaceById(String id) async {
    try {
      final response = await _supabase
          .from('places')
          .select()
          .eq('id', id)
          .single();

      return Place.fromJson(response);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<Place>> getPlacesByCity(String city) async {
    final response = await _supabase.from('places').select().eq('city', city);

    final data = List<Map<String, dynamic>>.from(response);

    return data.map((json) => Place.fromJson(json)).toList();
  }

  @override
  Future<List<Place>> getNearbyPlaces({
    required double latitude,
    required double longitude,
    double? radiusInKm,
  }) async {
    final response = await _supabase.rpc(
      'get_nearby_places',
      params: {
        'user_lat': latitude,
        'user_lng': longitude,
        'radius_km': radiusInKm ?? 5.0,
      },
    );

    final data = List<Map<String, dynamic>>.from(response);

    return data.map((json) => Place.fromJson(json)).toList();
  }

  @override
  Future<Place> addPlace(Place place) async {
    final response = await _supabase
        .from('places')
        .insert(place.toJson())
        .select()
        .single();

    return Place.fromJson(response);
  }

  @override
  Future<Place> updatePlace(Place place) async {
    final response = await _supabase
        .from('places')
        .update(place.toJson())
        .eq('id', place.id)
        .select()
        .single();

    return Place.fromJson(response);
  }

  @override
  Future<void> deletePlace(String id) async {
    await _supabase.from('places').delete().eq('id', id);
  }
}
