import 'package:daleelak/features/places/domain/models/place.dart';

abstract class PlaceState {}

class PlaceInitial extends PlaceState {}

class PlaceLoading extends PlaceState {}

class PlaceLoaded extends PlaceState {
  final List<Place> places;
  PlaceLoaded(this.places);
}

class PlaceDetailsLoaded extends PlaceState {
  final Place place;
  PlaceDetailsLoaded(this.place);
}

class PlaceError extends PlaceState {
  final String message;
  PlaceError(this.message);
}

class PlaceActionSuccess extends PlaceState {
  final String message;
  PlaceActionSuccess(this.message);
}
