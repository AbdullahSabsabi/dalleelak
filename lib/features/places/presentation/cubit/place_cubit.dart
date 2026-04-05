import 'package:daleelak/features/places/data/repo/place_repo.dart';
import 'package:daleelak/features/places/domain/models/place.dart';
import 'package:daleelak/features/places/presentation/cubit/place_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';

class PlaceCubit extends Cubit<PlaceState> {
  final PlaceRepository _repository;

  List<Place> _allPlaces = [];

  PlaceCubit(this._repository) : super(PlaceInitial());

  Future<void> getAllPlaces() async {
    emit(PlaceLoading());
    try {
      final places = await _repository.getAllPlaces();

      _allPlaces = places;

      emit(PlaceLoaded(places));
    } catch (e) {
      emit(PlaceError("فشل تحميل البيانات: ${e.toString()}"));
    }
  }

  Future<void> getPlacesByCity(String city) async {
    emit(PlaceLoading());
    try {
      final places = await _repository.getPlacesByCity(city);

      _allPlaces = places;

      emit(PlaceLoaded(places));
    } catch (e) {
      emit(PlaceError("خطأ في جلب أماكن $city"));
    }
  }

  void filterPlaces({
    String query = '',
    String category = 'الكل',
    String city = 'الكل',
    double? currentLat,
    double? currentLng,
  }) {
    List<Place> filtered = _allPlaces;

    if (query.isNotEmpty) {
      filtered = filtered
          .where(
            (p) =>
                p.name.contains(query) ||
                (p.description?.contains(query) ?? false),
          )
          .toList();
    }

    if (category != 'الكل') {
      filtered = filtered.where((p) => p.category == category).toList();
    }

    if (city != 'الكل') {
      filtered = filtered.where((p) => p.city == city).toList();
    }

    if (currentLat != null && currentLng != null) {
      filtered.sort((a, b) {
        final distanceA = Geolocator.distanceBetween(
          currentLat,
          currentLng,
          a.latitude,
          a.longitude,
        );
        final distanceB = Geolocator.distanceBetween(
          currentLat,
          currentLng,
          b.latitude,
          b.longitude,
        );
        return distanceA.compareTo(distanceB);
      });
    }

    emit(PlaceLoaded(filtered));
  }

  Future<void> getPlaceById(String id) async {
    emit(PlaceLoading());
    try {
      final place = await _repository.getPlaceById(id);
      if (place != null) {
        emit(PlaceDetailsLoaded(place));
      } else {
        emit(PlaceError("المكان غير موجود"));
      }
    } catch (e) {
      emit(PlaceError("خطأ في تحميل تفاصيل المكان"));
    }
  }

  Future<void> getNearbyPlaces({
    required double lat,
    required double lng,
  }) async {
    emit(PlaceLoading());
    try {
      final places = await _repository.getNearbyPlaces(
        latitude: lat,
        longitude: lng,
      );

      _allPlaces = places;

      emit(PlaceLoaded(places));
    } catch (e) {
      emit(PlaceError("فشل في تحديد الأماكن القريبة"));
    }
  }

  Future<void> addPlace(Place place) async {
    try {
      await _repository.addPlace(place);
      emit(PlaceActionSuccess("تمت إضافة المكان بنجاح"));
      getAllPlaces();
    } catch (e) {
      emit(PlaceError("فشل إضافة المكان الجديد"));
    }
  }

  Future<void> deletePlace(String id) async {
    try {
      await _repository.deletePlace(id);
      emit(PlaceActionSuccess("تم حذف المكان"));
      getAllPlaces();
    } catch (e) {
      emit(PlaceError("فشل حذف المكان"));
    }
  }
}
